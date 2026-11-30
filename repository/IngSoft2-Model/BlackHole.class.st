Class {
	#name : 'BlackHole',
	#superclass : 'Effect',
	#instVars : [
		'tilesToMove'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'operations' }
BlackHole >> applyTo: aSpaceship in: aGame [

	| actualPosition |
	actualPosition := aSpaceship getPosition.
	aSpaceship moveToPosition: actualPosition + tilesToMove.
	aGame registerAppliedEffect: self
]

{ #category : 'operations' }
BlackHole >> initialize [
	tilesToMove := -4
]

{ #category : 'operations' }
BlackHole >> reversed [
	tilesToMove := tilesToMove * -1
]
