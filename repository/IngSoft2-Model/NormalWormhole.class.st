Class {
	#name : 'NormalWormhole',
	#superclass : 'WormholeState',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
NormalWormhole >> destinationFor: aSpaceshipPosition on: aBoard [
	^ aBoard wormholeDestinationFor: aSpaceshipPosition
]

{ #category : 'as yet unclassified' }
NormalWormhole >> reversed [
	^ ReversedWormhole new
]
