Class {
	#name : 'ReversalCardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
ReversalCardTest >> testReversalCardMakesMoonWalkSendOtherSpaceshipsForward [

	| aGame aSpaceship aSpaceship2 aSpaceship3 aCard aTileBuilder aBoard finishLine |
	finishLine := 20.
	aCard := ReversalCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship with: OrderedCollection new.
	aSpaceship3 := Spaceship with: OrderedCollection new.
	aTileBuilder := TilesBuilder with: finishLine.
	aTileBuilder with: (MoonWalk for: 6) at: 4.
	aBoard := Board
		          withSize: finishLine
		          andWormholeFrom: 8
		          to: 15
		          and: aTileBuilder build.
	aGame := GameBuilder new
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship2;
					addSpaceship: aSpaceship3;
		         addBoard: aBoard;
		         addDice: (SequentialFixedDice onFaces: { 6. 4. 4 });
		         build.

	aGame playRoundUsing: aCard of: aSpaceship to:4.
	

	self assert: aGame numberOfActivePermanentCards equals: 1.
	self assert: (aGame getPositionOf: aSpaceship) equals: 12.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 4.
	self assert: (aGame getPositionOf: aSpaceship3) equals: 10.
	

]
