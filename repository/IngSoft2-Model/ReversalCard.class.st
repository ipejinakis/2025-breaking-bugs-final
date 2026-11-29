Class {
	#name : 'ReversalCard',
	#superclass : 'PermanentCard',
	#instVars : [
		'affectedTile',
		'affectedTileNumber'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'behavior' }
ReversalCard >> = anotherCard [ 
	^ anotherCard compareID: id
]

{ #category : 'behavior' }
ReversalCard >> checkIfEffectCanBeApplyToTarget: aTile [
	aTile ifNil: [ ^ NoEffectCard new ].
	^ self.

]

{ #category : 'behavior' }
ReversalCard >> compareID: anId [ 
	^ id = anId.
]

{ #category : 'behavior' }
ReversalCard >> implementEfectBy: aSpaceship on: aTileNumber in: aGame [
	affectedTileNumber := aTileNumber.
	aGame reverseTileAt: affectedTileNumber.
	aGame registerThrownCard: self
]

{ #category : 'initialization' }
ReversalCard >> initialize [
id := 'ReversalCard-' , (0 to: 9999) atRandom asString.
]

{ #category : 'behavior' }
ReversalCard >> undoEffect: aGame to: aTarget [
	aGame reverseTileAt: affectedTileNumber.
	affectedTileNumber := nil
]

{ #category : 'behavior' }
ReversalCard >> validTarget: aTileNumber for: aSpaceship in: aGame [
		aTileNumber ifNil: [ ^ nil ].
	(aGame tileAt: aTileNumber) ifNil: [ ^ nil ].
	^ aTileNumber

]
