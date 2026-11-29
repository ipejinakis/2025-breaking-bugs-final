Class {
	#name : 'GiveCardAction',
	#superclass : 'CardAction',
	#instVars : [
		'cardSupplier'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
GiveCardAction class >> supplying: aCardSupplier [ 
	^ self new initializeWith: aCardSupplier
]

{ #category : 'as yet unclassified' }
GiveCardAction >> applyTo: aSpaceship [ 
	aSpaceship receiveCard: cardSupplier value
]

{ #category : 'as yet unclassified' }
GiveCardAction >> initializeWith: aCardSupplier [ 
	cardSupplier := aCardSupplier
]

{ #category : 'as yet unclassified' }
GiveCardAction >> reversed [ 
	^ DiscardCardAction supplying: cardSupplier
]
