Class {
	#name : 'ProtectorCard',
	#superclass : 'PermanentCard',
	#instVars : [
		'affectedSpaceship',
		'protector'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'initialization' }
ProtectorCard >> = anotherCard [

^ (anotherCard compareID: id).
]

{ #category : 'initialization' }
ProtectorCard >> checkIfEffectCanBeApplyToTarget: aTargetSpaceship [
	aTargetSpaceship ifNil: [ ^ NoEffectCard new ].
	^ self.

]

{ #category : 'behavior' }
ProtectorCard >> compareID: anId [ 
	^ id = anId.
]

{ #category : 'behavior' }
ProtectorCard >> implementEfectBy: aSpaceship on: aTargetSpaceship in: aGame [
	affectedSpaceship := aSpaceship.
	protector := aTargetSpaceship .
	aSpaceship makeSpaceshipProtectedBy: aTargetSpaceship.
	aTargetSpaceship makeHimProtectorOf: aSpaceship.
	aGame registerThrownCard: self.
]

{ #category : 'initialization' }
ProtectorCard >> initialize [
id := 'ProtectorCard-' , (0 to: 9999) atRandom asString.
]

{ #category : 'behavior' }
ProtectorCard >> undoEffect: aGame to: aTargetSpaceship [ 

	affectedSpaceship quit: protector.
]
