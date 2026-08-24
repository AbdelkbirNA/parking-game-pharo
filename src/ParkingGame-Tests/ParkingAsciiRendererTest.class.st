Class {
	#name : 'ParkingAsciiRendererTest',
	#superclass : 'TestCase',
	#category : 'ParkingGame-Tests'
}

{ #category : 'helpers' }
ParkingAsciiRendererTest >> canonicalParking [
	| parking |
	parking := Parking target: $X.
	parking addVehicle: (self horizontalVehicle: $A at: 1 @ 1 length: 2).
	parking addVehicle: (self verticalVehicle: $B at: 4 @ 1 length: 3).
	parking addVehicle: (self horizontalVehicle: $C at: 1 @ 3 length: 2).
	parking addVehicle: (self verticalVehicle: $X at: 4 @ 4 length: 2).
	^ parking
]

{ #category : 'helpers' }
ParkingAsciiRendererTest >> horizontalVehicle: anIdentifier at: aPoint length: aLength [
	^ ParkingVehicle
		identifiedBy: anIdentifier
		at: aPoint
		length: aLength
		orientation: #horizontal
]

{ #category : 'helpers' }
ParkingAsciiRendererTest >> lines: lines [
	^ String streamContents: [ :stream |
		lines
			do: [ :line | stream nextPutAll: line ]
			separatedBy: [ stream nextPut: Character lf ] ]
]

{ #category : 'tests - rendering' }
ParkingAsciiRendererTest >> testEmptyParkingRendering [
	| parking expected |
	parking := Parking target: $X.
	expected := self lines: {
		'+------+'.
		'|      |'.
		'|      |'.
		'|      |'.
		'|      |'.
		'|      |'.
		'|      |'.
		'+---=--+' }.
	self assert: (ParkingAsciiRenderer on: parking) render equals: expected
]

{ #category : 'tests - rendering' }
ParkingAsciiRendererTest >> testPopulatedCanonicalRendering [
	| expected |
	expected := self lines: {
		'+------+'.
		'|AA B  |'.
		'|   B  |'.
		'|CC B  |'.
		'|   X  |'.
		'|   X  |'.
		'|      |'.
		'+---=--+' }.
	self assert: (ParkingAsciiRenderer on: self canonicalParking) render equals: expected
]

{ #category : 'tests - rendering' }
ParkingAsciiRendererTest >> testRenderingDoesNotMutateParking [
	| parking renderer targetPosition |
	parking := self canonicalParking.
	renderer := ParkingAsciiRenderer on: parking.
	targetPosition := (parking vehicleIdentifiedBy: $X) position.
	renderer render.
	renderer render.
	renderer render.
	self assert: (parking vehicleIdentifiedBy: $X) position equals: targetPosition.
	self assert: (parking vehicleIdentifiedBy: $A) position equals: 1 @ 1
]

{ #category : 'helpers' }
ParkingAsciiRendererTest >> verticalVehicle: anIdentifier at: aPoint length: aLength [
	^ ParkingVehicle
		identifiedBy: anIdentifier
		at: aPoint
		length: aLength
		orientation: #vertical
]

