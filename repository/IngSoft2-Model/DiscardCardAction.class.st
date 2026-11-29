Class {
	#name : 'DiscardCardAction',
	#superclass : 'CardAction',
	#instVars : [
		'cardSupplier'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
DiscardCardAction class >> supplying: aCardSupplier [ 
	^ self new initializeWith: aCardSupplier
]

{ #category : 'initialization' }
DiscardCardAction >> applyTo: aSpaceship [ 
	aSpaceship discardRandomCard
]

{ #category : 'initialization' }
DiscardCardAction >> initializeWith: aCardSupplier [ 
	cardSupplier := aCardSupplier
]

{ #category : 'initialization' }
DiscardCardAction >> reversed [ 
	^ GiveCardAction supplying: cardSupplier
]
