Class {
	#name : 'Parking',
	#superclass : 'Object',
	#instVars : [
		'vehicles',
		'targetIdentifier'
	],
	#category : 'ParkingGame-Core'
}

{ #category : 'instance creation' }
Parking class >> target: anIdentifier [
	^ self new initializeTarget: anIdentifier
]

{ #category : 'vehicles' }
Parking >> addVehicle: aVehicle [
	self validateVehicleObject: aVehicle.
	self validateNewIdentifier: aVehicle identifier.
	self validateVehicleInsideParking: aVehicle.
	self validateNoOverlapFor: aVehicle.
	aVehicle identifier = targetIdentifier
		ifTrue: [ self validateTargetVehicle: aVehicle ].
	vehicles at: aVehicle identifier put: aVehicle.
	^ aVehicle
]

{ #category : 'movement' }
Parking >> canMoveVehicle: anIdentifier by: aDisplacement [
	| vehicle |
	vehicle := self vehicleIdentifiedBy: anIdentifier.
	^ self canMoveVehicleObject: vehicle by: aDisplacement
]

{ #category : 'private' }
Parking >> canMoveVehicleObject: vehicle by: aDisplacement [
	self validateDisplacement: aDisplacement.
	aDisplacement = 0 ifTrue: [ ^ true ].
	1 to: aDisplacement abs do: [ :step |
		| signedStep positions |
		signedStep := aDisplacement sign * step.
		positions := vehicle occupiedPositionsAfterMovingBy: signedStep.
		(self positionsAreInsideParking: positions)
			ifFalse: [ ^ false ].
		(self positions: positions collideWithVehicleOtherThan: vehicle)
			ifTrue: [ ^ false ] ].
	^ true
]

{ #category : 'accessing' }
Parking >> exitColumn [
	^ 4
]

{ #category : 'accessing' }
Parking >> height [
	^ 6
]

{ #category : 'initialization' }
Parking >> initializeTarget: anIdentifier [
	self validateIdentifier: anIdentifier.
	vehicles := Dictionary new.
	targetIdentifier := anIdentifier.
	^ self
]

{ #category : 'testing' }
Parking >> isSolved [
	| target |
	target := self targetVehicle.
	^ target position y + target length - 1 = self height
]

{ #category : 'movement' }
Parking >> moveVehicle: anIdentifier by: aDisplacement [
	| vehicle |
	vehicle := self vehicleIdentifiedBy: anIdentifier.
	(self canMoveVehicleObject: vehicle by: aDisplacement)
		ifFalse: [ ^ false ].
	vehicle moveBy: aDisplacement.
	^ true
]

{ #category : 'private' }
Parking >> positionIsInsideParking: aPoint [
	^ (aPoint x between: 1 and: self width)
		and: [ aPoint y between: 1 and: self height ]
]

{ #category : 'private' }
Parking >> positions: positions collideWithVehicleOtherThan: movingVehicle [
	^ positions anySatisfy: [ :each |
		| occupant |
		occupant := self vehicleAt: each.
		occupant notNil and: [ occupant ~~ movingVehicle ] ]
]

{ #category : 'private' }
Parking >> positionsAreInsideParking: positions [
	^ positions allSatisfy: [ :each | self positionIsInsideParking: each ]
]

{ #category : 'vehicles' }
Parking >> targetVehicle [
	^ self vehicleIdentifiedBy: targetIdentifier
]

{ #category : 'validation' }
Parking >> validateDisplacement: aDisplacement [
	(aDisplacement isKindOf: Integer)
		ifFalse: [ ParkingError signal: 'Movement displacement must be an Integer' ]
]

{ #category : 'validation' }
Parking >> validateIdentifier: anIdentifier [
	anIdentifier isCharacter
		ifFalse: [ ParkingError signal: 'Identifier must be a Character' ]
]

{ #category : 'validation' }
Parking >> validateNewIdentifier: anIdentifier [
	(vehicles includesKey: anIdentifier)
		ifTrue: [ ParkingError signal: 'Duplicate vehicle identifier: ', anIdentifier asString ]
]

{ #category : 'validation' }
Parking >> validateNoOverlapFor: aVehicle [
	aVehicle occupiedPositions do: [ :each |
		(self vehicleAt: each) ifNotNil: [
			ParkingError signal: 'Vehicle ', aVehicle identifier asString, ' overlaps an existing vehicle' ] ]
]

{ #category : 'validation' }
Parking >> validatePositionArgument: aPoint [
	aPoint isPoint
		ifFalse: [ ParkingError signal: 'Parking position must be a Point' ].
	((aPoint x isKindOf: Integer) and: [ aPoint y isKindOf: Integer ])
		ifFalse: [ ParkingError signal: 'Parking position coordinates must be Integers' ].
	(self positionIsInsideParking: aPoint)
		ifFalse: [ ParkingError signal: 'Parking position is outside the 6x6 parking' ]
]

{ #category : 'validation' }
Parking >> validateTargetVehicle: aVehicle [
	aVehicle orientation = #vertical
		ifFalse: [ ParkingError signal: 'Target vehicle must be vertical' ].
	aVehicle position x = self exitColumn
		ifFalse: [ ParkingError signal: 'Target vehicle must be in exit column ', self exitColumn asString ]
]

{ #category : 'validation' }
Parking >> validateVehicleInsideParking: aVehicle [
	(self positionsAreInsideParking: aVehicle occupiedPositions)
		ifFalse: [ ParkingError signal: 'Vehicle ', aVehicle identifier asString, ' is outside the 6x6 parking' ]
]

{ #category : 'validation' }
Parking >> validateVehicleObject: anObject [
	(anObject isKindOf: ParkingVehicle)
		ifFalse: [ ParkingError signal: 'Expected a ParkingVehicle' ]
]

{ #category : 'vehicles' }
Parking >> vehicleAt: aPoint [
	self validatePositionArgument: aPoint.
	^ vehicles values
		detect: [ :vehicle | vehicle occupiedPositions includes: aPoint ]
		ifNone: [ nil ]
]

{ #category : 'vehicles' }
Parking >> vehicleIdentifiedBy: anIdentifier [
	self validateIdentifier: anIdentifier.
	^ vehicles
		at: anIdentifier
		ifAbsent: [ ParkingError signal: 'Unknown vehicle: ', anIdentifier asString ]
]

{ #category : 'accessing' }
Parking >> width [
	^ 6
]
