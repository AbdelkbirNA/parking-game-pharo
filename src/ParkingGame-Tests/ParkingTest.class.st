Class {
	#name : 'ParkingTest',
	#superclass : 'TestCase',
	#category : 'ParkingGame-Tests'
}

{ #category : 'helpers' }
ParkingTest >> horizontalVehicle: anIdentifier at: aPoint length: aLength [
	^ ParkingVehicle
		identifiedBy: anIdentifier
		at: aPoint
		length: aLength
		orientation: #horizontal
]

{ #category : 'helpers' }
ParkingTest >> parkingWithTarget [
	| parking |
	parking := Parking target: $X.
	parking addVehicle: (self verticalVehicle: $X at: 4 @ 4 length: 2).
	^ parking
]

{ #category : 'tests - movement' }
ParkingTest >> testCanMoveDoesNotMutateState [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self horizontalVehicle: $A at: 1 @ 1 length: 2.
	parking addVehicle: vehicle.
	parking canMoveVehicle: $A by: 2.
	self assert: vehicle position equals: 1 @ 1
]

{ #category : 'tests - movement' }
ParkingTest >> testCannotCrossBottomBoundary [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self verticalVehicle: $A at: 1 @ 5 length: 2.
	parking addVehicle: vehicle.
	self deny: (parking canMoveVehicle: $A by: 1)
]

{ #category : 'tests - movement' }
ParkingTest >> testCannotCrossLeftBoundary [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self horizontalVehicle: $A at: 1 @ 1 length: 2.
	parking addVehicle: vehicle.
	self deny: (parking canMoveVehicle: $A by: -1)
]

{ #category : 'tests - movement' }
ParkingTest >> testCannotCrossRightBoundary [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self horizontalVehicle: $A at: 5 @ 1 length: 2.
	parking addVehicle: vehicle.
	self deny: (parking canMoveVehicle: $A by: 1)
]

{ #category : 'tests - movement' }
ParkingTest >> testCannotCrossTopBoundary [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self verticalVehicle: $A at: 1 @ 1 length: 2.
	parking addVehicle: vehicle.
	self deny: (parking canMoveVehicle: $A by: -1)
]

{ #category : 'tests - configuration' }
ParkingTest >> testDuplicateIdentifierRaisesParkingError [
	| parking |
	parking := Parking target: $X.
	parking addVehicle: (self horizontalVehicle: $A at: 1 @ 1 length: 2).
	self
		should: [ parking addVehicle: (self verticalVehicle: $A at: 4 @ 1 length: 2) ]
		raise: ParkingError
]

{ #category : 'tests - configuration' }
ParkingTest >> testInitialOverlapRaisesParkingError [
	| parking |
	parking := Parking target: $X.
	parking addVehicle: (self horizontalVehicle: $A at: 1 @ 1 length: 2).
	self
		should: [ parking addVehicle: (self verticalVehicle: $B at: 2 @ 1 length: 2) ]
		raise: ParkingError
]

{ #category : 'tests - configuration' }
ParkingTest >> testInitialVehicleOutsideParkingRaisesParkingError [
	| parking |
	parking := Parking target: $X.
	self
		should: [ parking addVehicle: (self horizontalVehicle: $A at: 5 @ 1 length: 3) ]
		raise: ParkingError
]

{ #category : 'tests - victory' }
ParkingTest >> testIsSolvedFalseBeforeTargetReachesBottom [
	| parking |
	parking := self parkingWithTarget.
	self deny: parking isSolved
]

{ #category : 'tests - victory' }
ParkingTest >> testIsSolvedTrueWhenTargetReachesBottom [
	| parking |
	parking := self parkingWithTarget.
	parking moveVehicle: $X by: 1.
	self assert: parking isSolved
]

{ #category : 'tests - configuration' }
ParkingTest >> testMissingTargetRaisesParkingError [
	| parking |
	parking := Parking target: $X.
	self should: [ parking targetVehicle ] raise: ParkingError.
	self should: [ parking isSolved ] raise: ParkingError
]

{ #category : 'tests - movement' }
ParkingTest >> testMoveVehicleBlockedReturnsFalse [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self horizontalVehicle: $A at: 1 @ 1 length: 2.
	parking addVehicle: vehicle.
	parking addVehicle: (self horizontalVehicle: $B at: 3 @ 1 length: 1).
	self deny: (parking moveVehicle: $A by: 1).
	self assert: vehicle position equals: 1 @ 1
]

{ #category : 'tests - movement' }
ParkingTest >> testMoveVehicleCanReuseFormerOwnCells [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self horizontalVehicle: $A at: 1 @ 1 length: 2.
	parking addVehicle: vehicle.
	self assert: (parking moveVehicle: $A by: 1).
	self assert: vehicle position equals: 2 @ 1
]

{ #category : 'tests - movement' }
ParkingTest >> testMultiCellMovementCannotJumpObstacleAndIsAtomic [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self horizontalVehicle: $A at: 1 @ 1 length: 2.
	parking addVehicle: vehicle.
	parking addVehicle: (self horizontalVehicle: $B at: 4 @ 1 length: 1).
	self deny: (parking canMoveVehicle: $A by: 4).
	self deny: (parking moveVehicle: $A by: 4).
	self assert: vehicle position equals: 1 @ 1
]

{ #category : 'tests - movement' }
ParkingTest >> testNonIntegerMovementRaisesParkingError [
	| parking |
	parking := Parking target: $X.
	parking addVehicle: (self horizontalVehicle: $A at: 1 @ 1 length: 2).
	self should: [ parking canMoveVehicle: $A by: 1.5 ] raise: ParkingError.
	self should: [ parking moveVehicle: $A by: 1.5 ] raise: ParkingError
]

{ #category : 'tests - configuration' }
ParkingTest >> testParkingDimensionsAreFixed [
	| parking |
	parking := Parking target: $X.
	self assert: parking width equals: 6.
	self assert: parking height equals: 6.
	self assert: parking exitColumn equals: 4
]

{ #category : 'tests - configuration' }
ParkingTest >> testParkingTargetMustBeCharacter [
	self should: [ Parking target: 'X' ] raise: ParkingError
]

{ #category : 'tests - configuration' }
ParkingTest >> testRejectsWrongTargetColumn [
	| parking |
	parking := Parking target: $X.
	self
		should: [ parking addVehicle: (self verticalVehicle: $X at: 3 @ 1 length: 2) ]
		raise: ParkingError
]

{ #category : 'tests - configuration' }
ParkingTest >> testRejectsWrongTargetOrientation [
	| parking |
	parking := Parking target: $X.
	self
		should: [ parking addVehicle: (self horizontalVehicle: $X at: 4 @ 1 length: 2) ]
		raise: ParkingError
]

{ #category : 'tests - configuration' }
ParkingTest >> testRetrievesVehicleByIdentifier [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self horizontalVehicle: $A at: 1 @ 1 length: 2.
	parking addVehicle: vehicle.
	self assert: (parking vehicleIdentifiedBy: $A) identicalTo: vehicle
]

{ #category : 'tests - movement' }
ParkingTest >> testHorizontalMovementLeft [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self horizontalVehicle: $A at: 3 @ 1 length: 2.
	parking addVehicle: vehicle.
	self assert: (parking moveVehicle: $A by: -2).
	self assert: vehicle position equals: 1 @ 1
]

{ #category : 'tests - movement' }
ParkingTest >> testHorizontalMovementRight [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self horizontalVehicle: $A at: 1 @ 1 length: 2.
	parking addVehicle: vehicle.
	self assert: (parking moveVehicle: $A by: 2).
	self assert: vehicle position equals: 3 @ 1
]

{ #category : 'tests - movement' }
ParkingTest >> testImmediateBlockingVehicleCausesCanMoveFalse [
	| parking |
	parking := Parking target: $X.
	parking addVehicle: (self horizontalVehicle: $A at: 1 @ 1 length: 2).
	parking addVehicle: (self horizontalVehicle: $B at: 3 @ 1 length: 1).
	self deny: (parking canMoveVehicle: $A by: 1)
]

{ #category : 'tests - movement' }
ParkingTest >> testUnknownVehicleRaisesParkingError [
	| parking |
	parking := Parking target: $X.
	self should: [ parking canMoveVehicle: $Z by: 1 ] raise: ParkingError.
	self should: [ parking moveVehicle: $Z by: 1 ] raise: ParkingError
]

{ #category : 'tests - movement' }
ParkingTest >> testVerticalMovementDown [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self verticalVehicle: $A at: 1 @ 1 length: 2.
	parking addVehicle: vehicle.
	self assert: (parking moveVehicle: $A by: 2).
	self assert: vehicle position equals: 1 @ 3
]

{ #category : 'tests - movement' }
ParkingTest >> testVerticalMovementUp [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self verticalVehicle: $A at: 1 @ 3 length: 2.
	parking addVehicle: vehicle.
	self assert: (parking moveVehicle: $A by: -2).
	self assert: vehicle position equals: 1 @ 1
]

{ #category : 'tests - configuration' }
ParkingTest >> testVehicleAtReturnsNilForEmptyPosition [
	| parking |
	parking := Parking target: $X.
	parking addVehicle: (self horizontalVehicle: $A at: 1 @ 1 length: 2).
	self assert: (parking vehicleAt: 6 @ 6) equals: nil
]

{ #category : 'tests - configuration' }
ParkingTest >> testVehicleAtOutOfBoardPositionRaisesParkingError [
	| parking |
	parking := Parking target: $X.
	self should: [ parking vehicleAt: 7 @ 1 ] raise: ParkingError
]

{ #category : 'tests - configuration' }
ParkingTest >> testVehicleAtReturnsVehicleForOccupiedPosition [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self horizontalVehicle: $A at: 1 @ 1 length: 2.
	parking addVehicle: vehicle.
	self assert: (parking vehicleAt: 2 @ 1) identicalTo: vehicle
]

{ #category : 'tests - movement' }
ParkingTest >> testZeroDisplacementReturnsTrueAndChangesNothing [
	| parking vehicle |
	parking := Parking target: $X.
	vehicle := self horizontalVehicle: $A at: 1 @ 1 length: 2.
	parking addVehicle: vehicle.
	self assert: (parking canMoveVehicle: $A by: 0).
	self assert: (parking moveVehicle: $A by: 0).
	self assert: vehicle position equals: 1 @ 1
]

{ #category : 'helpers' }
ParkingTest >> verticalVehicle: anIdentifier at: aPoint length: aLength [
	^ ParkingVehicle
		identifiedBy: anIdentifier
		at: aPoint
		length: aLength
		orientation: #vertical
]
