Class {
	#name : 'BaselineOfParkingGame',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfParkingGame'
}

{ #category : 'baselines' }
BaselineOfParkingGame >> baseline: spec [
	<baseline>
	spec for: #common do: [
		spec package: 'ParkingGame-Core'.
		spec package: 'ParkingGame-Tests' with: [
			spec requires: #('ParkingGame-Core') ].
		spec group: 'Core' with: #('ParkingGame-Core').
		spec group: 'Tests' with: #('ParkingGame-Tests').
		spec group: 'default' with: #('Core' 'Tests') ]
]

