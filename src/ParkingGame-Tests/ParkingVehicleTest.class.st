Class {
	#name : 'ParkingVehicleTest',
	#superclass : 'TestCase',
	#category : 'ParkingGame-Tests'
}

{ #category : 'tests - validation' }
ParkingVehicleTest >> testInvalidOrientationRaisesParkingError [
	self
		should: [
			ParkingVehicle
				identifiedBy: $A
				at: 1 @ 1
				length: 2
				orientation: #diagonal ]
		raise: ParkingError
]

{ #category : 'tests - validation' }
ParkingVehicleTest >> testNegativeLengthRaisesParkingError [
	self
		should: [
			ParkingVehicle
				identifiedBy: $A
				at: 1 @ 1
				length: -1
				orientation: #horizontal ]
		raise: ParkingError
]

{ #category : 'tests - validation' }
ParkingVehicleTest >> testNonCharacterIdentifierRaisesParkingError [
	self
		should: [
			ParkingVehicle
				identifiedBy: 'A'
				at: 1 @ 1
				length: 2
				orientation: #horizontal ]
		raise: ParkingError
]

{ #category : 'tests - validation' }
ParkingVehicleTest >> testNonIntegerDisplacementRaisesParkingError [
	| vehicle |
	vehicle := ParkingVehicle
		identifiedBy: $A
		at: 1 @ 1
		length: 2
		orientation: #horizontal.
	self
		should: [ vehicle positionAfterMovingBy: 1.5 ]
		raise: ParkingError
]

{ #category : 'tests - validation' }
ParkingVehicleTest >> testNonIntegerLengthRaisesParkingError [
	self
		should: [
			ParkingVehicle
				identifiedBy: $A
				at: 1 @ 1
				length: 2.5
				orientation: #horizontal ]
		raise: ParkingError
]

{ #category : 'tests - validation' }
ParkingVehicleTest >> testPointWithNonIntegerCoordinateRaisesParkingError [
	self
		should: [
			ParkingVehicle
				identifiedBy: $A
				at: 1.5 @ 1
				length: 2
				orientation: #horizontal ]
		raise: ParkingError
]

{ #category : 'tests - validation' }
ParkingVehicleTest >> testPositionMustBePoint [
	self
		should: [
			ParkingVehicle
				identifiedBy: $A
				at: #(1 1)
				length: 2
				orientation: #horizontal ]
		raise: ParkingError
]

{ #category : 'tests - geometry' }
ParkingVehicleTest >> testHorizontalHypotheticalPositiveMovement [
	| vehicle |
	vehicle := ParkingVehicle
		identifiedBy: $A
		at: 2 @ 3
		length: 3
		orientation: #horizontal.
	self assert: (vehicle positionAfterMovingBy: 2) equals: 4 @ 3
]

{ #category : 'tests - geometry' }
ParkingVehicleTest >> testHorizontalOccupiedPositions [
	| vehicle |
	vehicle := ParkingVehicle
		identifiedBy: $A
		at: 2 @ 3
		length: 3
		orientation: #horizontal.
	self
		assert: vehicle occupiedPositions asArray
		equals: { 2 @ 3. 3 @ 3. 4 @ 3 }
]

{ #category : 'tests - geometry' }
ParkingVehicleTest >> testHypotheticalMovementDoesNotMutatePosition [
	| vehicle |
	vehicle := ParkingVehicle
		identifiedBy: $A
		at: 2 @ 3
		length: 3
		orientation: #horizontal.
	vehicle positionAfterMovingBy: 2.
	self assert: vehicle position equals: 2 @ 3
]

{ #category : 'tests - geometry' }
ParkingVehicleTest >> testVerticalHypotheticalNegativeMovement [
	| vehicle |
	vehicle := ParkingVehicle
		identifiedBy: $B
		at: 4 @ 4
		length: 3
		orientation: #vertical.
	self assert: (vehicle positionAfterMovingBy: -2) equals: 4 @ 2
]

{ #category : 'tests - geometry' }
ParkingVehicleTest >> testVerticalOccupiedPositions [
	| vehicle |
	vehicle := ParkingVehicle
		identifiedBy: $B
		at: 4 @ 2
		length: 3
		orientation: #vertical.
	self
		assert: vehicle occupiedPositions asArray
		equals: { 4 @ 2. 4 @ 3. 4 @ 4 }
]

{ #category : 'tests - validation' }
ParkingVehicleTest >> testZeroLengthRaisesParkingError [
	self
		should: [
			ParkingVehicle
				identifiedBy: $A
				at: 1 @ 1
				length: 0
				orientation: #horizontal ]
		raise: ParkingError
]

