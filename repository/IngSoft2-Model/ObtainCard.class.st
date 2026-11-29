Class {
	#name : 'ObtainCard',
	#superclass : 'Effect',
	#instVars : [
		'cardSupplier',
		'cardAction'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
ObtainCard class >> new [
	^ super new initializeWith: [ RandomCard obtainCard ].
]

{ #category : 'instance creation' }
ObtainCard class >> with: aSpecificCard [ 
	^ self new initializeWith: [ aSpecificCard ].
]

{ #category : 'initialization' }
ObtainCard >> applyTo: aSpaceship in: aGame [ 
	cardAction applyTo: aSpaceship
]

{ #category : 'initialization' }
ObtainCard >> initializeWith: aCardSupplier [ 
	cardAction := GiveCardAction supplying: aCardSupplier
]

{ #category : 'initialization' }
ObtainCard >> reversed [ 
	cardAction := cardAction reversed
]
