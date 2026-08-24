Class {
	#name : 'ParkingVehicle',
	#superclass : 'Object',
	#instVars : [
		'identifier',
		'position',
		'length',
		'orientation'
	],
	#category : 'ParkingGame-Core'
}

{ #category : 'instance creation' }
ParkingVehicle class >> identifiedBy: anIdentifier at: aPoint length: aLength orientation: anOrientation [
	^ self new
		initializeIdentifiedBy: anIdentifier
		at: aPoint
		length: aLength
		orientation: anOrientation
]

{ #category : 'accessing' }
ParkingVehicle >> identifier [
	^ identifier
]

{ #category : 'initialization' }
ParkingVehicle >> initializeIdentifiedBy: anIdentifier at: aPoint length: aLength orientation: anOrientation [
	self
		validateIdentifier: anIdentifier;
		validatePosition: aPoint;
		validateLength: aLength;
		validateOrientation: anOrientation.
	identifier := anIdentifier.
	position := aPoint.
	length := aLength.
	orientation := anOrientation.
	^ self
]

{ #category : 'accessing' }
ParkingVehicle >> length [
	^ length
]

{ #category : 'private' }
ParkingVehicle >> moveBy: aDisplacement [
	position := self positionAfterMovingBy: aDisplacement
]

{ #category : 'geometry' }
ParkingVehicle >> occupiedPositions [
	^ self occupiedPositionsFrom: position
]

{ #category : 'geometry' }
ParkingVehicle >> occupiedPositionsAfterMovingBy: aDisplacement [
	^ self occupiedPositionsFrom: (self positionAfterMovingBy: aDisplacement)
]

{ #category : 'private' }
ParkingVehicle >> occupiedPositionsFrom: aPoint [
	^ (1 to: length) collect: [ :index |
		orientation = #horizontal
			ifTrue: [ aPoint + ((index - 1) @ 0) ]
			ifFalse: [ aPoint + (0 @ (index - 1)) ] ]
]

{ #category : 'accessing' }
ParkingVehicle >> orientation [
	^ orientation
]

{ #category : 'accessing' }
ParkingVehicle >> position [
	^ position
]

{ #category : 'geometry' }
ParkingVehicle >> positionAfterMovingBy: aDisplacement [
	self validateDisplacement: aDisplacement.
	^ orientation = #horizontal
		ifTrue: [ position + (aDisplacement @ 0) ]
		ifFalse: [ position + (0 @ aDisplacement) ]
]

{ #category : 'validation' }
ParkingVehicle >> validateDisplacement: aDisplacement [
	(aDisplacement isKindOf: Integer)
		ifFalse: [ ParkingError signal: 'Movement displacement must be an Integer' ]
]

{ #category : 'validation' }
ParkingVehicle >> validateIdentifier: anIdentifier [
	(anIdentifier class = Character)
		ifFalse: [ ParkingError signal: 'Vehicle identifier must be a Character' ]
]

{ #category : 'validation' }
ParkingVehicle >> validateLength: aLength [
	((aLength isKindOf: Integer) and: [ aLength > 0 ])
		ifFalse: [ ParkingError signal: 'Vehicle length must be a positive Integer' ]
]

{ #category : 'validation' }
ParkingVehicle >> validateOrientation: anOrientation [
	(#(#horizontal #vertical) includes: anOrientation)
		ifFalse: [ ParkingError signal: 'Vehicle orientation must be #horizontal or #vertical' ]
]

{ #category : 'validation' }
ParkingVehicle >> validatePosition: aPoint [
	(aPoint class = Point)
		ifFalse: [ ParkingError signal: 'Vehicle position must be a Point' ].
	((aPoint x isKindOf: Integer) and: [ aPoint y isKindOf: Integer ])
		ifFalse: [ ParkingError signal: 'Vehicle position coordinates must be Integers' ]
]

