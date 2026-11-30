Class {
	#name : 'HyperSpaceJump',
	#superclass : 'Effect',
	#instVars : [
		'tilesToMove'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'operations' }
HyperSpaceJump >> applyTo: aSpaceship in: aGame [
	| actualPosition |
	actualPosition := aSpaceship getPosition.
	aSpaceship moveToPosition: actualPosition + tilesToMove.
	aSpaceship lowerAShield.
	aGame registerAppliedEffect: self
]

{ #category : 'operations' }
HyperSpaceJump >> initialize [
	tilesToMove := 4
]

{ #category : 'operations' }
HyperSpaceJump >> reversed [
	tilesToMove := tilesToMove * -1
]
