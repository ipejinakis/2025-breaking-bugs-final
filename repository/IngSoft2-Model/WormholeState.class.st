Class {
	#name : 'WormholeState',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
WormholeState >> destinationFor: aSpaceshipPosition on: aBoard [
	self subclassResponsibility
]

{ #category : 'as yet unclassified' }
WormholeState >> reversed [
	self subclassResponsibility
]
