Class {
	#name : 'CardAction',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'converting' }
CardAction class >> reversed [ 
	self subclassResponsibility
]

{ #category : 'as yet unclassified' }
CardAction class >> supplying: aCardSupplier [ 
	^ self new initializeWith: aCardSupplier
]

{ #category : 'operations' }
CardAction >> applyTo: aSpaceship [ 
	self subclassResponsibility
]
