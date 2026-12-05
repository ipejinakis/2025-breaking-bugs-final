Class {
	#name : 'ReversedWormhole',
	#superclass : 'WormholeState',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
ReversedWormhole >> destinationFor: aSpaceshipPosition on: aBoard [
	^ aBoard reversedWormholeDestinationFor: aSpaceshipPosition
]

{ #category : 'as yet unclassified' }
ReversedWormhole >> reversed [
	^ NormalWormhole new
]
