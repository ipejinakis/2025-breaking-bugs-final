Class {
	#name : 'CardAction',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
CardAction class >> supplying: aCardSupplier [ 
	^ self new initializeWith: aCardSupplier
]

{ #category : 'operations' }
CardAction >> applyTo: aSpaceship [ 
	self subclassResponsibility
]

{ #category : 'operations' }
CardAction >> reversed [
	self subclassResponsibility
]
