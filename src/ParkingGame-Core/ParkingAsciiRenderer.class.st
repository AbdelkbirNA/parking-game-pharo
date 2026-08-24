Class {
	#name : 'ParkingAsciiRenderer',
	#superclass : 'Object',
	#instVars : [
		'parking'
	],
	#category : 'ParkingGame-Core'
}

{ #category : 'instance creation' }
ParkingAsciiRenderer class >> on: aParking [
	^ self new initializeOn: aParking
]

{ #category : 'private' }
ParkingAsciiRenderer >> characterAtColumn: column row: row [
	| vehicle |
	vehicle := parking vehicleAt: column @ row.
	^ vehicle
		ifNil: [ Character space ]
		ifNotNil: [ vehicle identifier ]
]

{ #category : 'initialization' }
ParkingAsciiRenderer >> initializeOn: aParking [
	parking := aParking.
	^ self
]

{ #category : 'rendering' }
ParkingAsciiRenderer >> render [
	^ String streamContents: [ :stream |
		self renderTopBorderOn: stream.
		stream nextPut: Character lf.
		1 to: parking height do: [ :row |
			self renderRow: row on: stream.
			stream nextPut: Character lf ].
		self renderBottomBorderOn: stream ]
]

{ #category : 'private' }
ParkingAsciiRenderer >> renderBottomBorderOn: stream [
	stream nextPut: $+.
	1 to: parking width do: [ :column |
		stream nextPut: (column = parking exitColumn
			ifTrue: [ $= ]
			ifFalse: [ $- ]) ].
	stream nextPut: $+
]

{ #category : 'private' }
ParkingAsciiRenderer >> renderRow: row on: stream [
	stream nextPut: $|.
	1 to: parking width do: [ :column |
		stream nextPut: (self characterAtColumn: column row: row) ].
	stream nextPut: $|
]

{ #category : 'private' }
ParkingAsciiRenderer >> renderTopBorderOn: stream [
	stream nextPut: $+.
	parking width timesRepeat: [ stream nextPut: $- ].
	stream nextPut: $+
]

