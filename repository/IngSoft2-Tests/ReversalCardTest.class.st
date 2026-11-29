Class {
	#name : 'ReversalCardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
ReversalCardTest >> testCancelationCardUndoesReversalOnMoonWalk [

	| aGame aSpaceship aSpaceship2 aReversalCard aCancelationCard aTileBuilder aBoard finishLine |
	finishLine := 20.
	aReversalCard := ReversalCard new.
	aCancelationCard := CancelationCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aReversalCard).
	aSpaceship2 := Spaceship with: (OrderedCollection with: aCancelationCard).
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
		         addBoard: aBoard;
		         addDice: (SequentialFixedDice onFaces: { 6. 3. 1. 1 });
		         build.

	aGame playRoundUsing: aReversalCard of: aSpaceship to: 4.
	self assert: aGame numberOfActivePermanentCards equals: 1.

	aGame playInstant: aCancelationCard of: aSpaceship2 on: aReversalCard.
	self assert: aGame numberOfActivePermanentCards equals: 0.
 
	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship) equals: 1.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 4
]

{ #category : 'tests' }
ReversalCardTest >> testReversalCardMakesAtomicBombKeepItsEffect [

	| aGame aSpaceship aSpaceship2 aCard aTileBuilder aBoard finishLine |
	finishLine := 20.
	aCard := ReversalCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship with: OrderedCollection new.
	aTileBuilder := TilesBuilder with: finishLine.
	aTileBuilder with: (AtomicBomb new) at: 4.
	aBoard := Board
		          withSize: finishLine
		          andWormholeFrom: 8
		          to: 15
		          and: aTileBuilder build.
	aGame := GameBuilder new
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship2;
		         addBoard: aBoard;
		         addDice: (SequentialFixedDice onFaces: { 6. 4.});
		         build.

	aGame playRoundUsing: aCard of: aSpaceship to:4.
	

	self assert: aGame numberOfActivePermanentCards equals: 1.
	self assert: (aGame getPositionOf: aSpaceship) equals: 0.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 0.
	self assert: (aGame getShieldsOf: aSpaceship) equals: 2.
	self assert: (aGame getShieldsOf: aSpaceship2) equals: 2.
	

]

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

{ #category : 'tests' }
ReversalCardTest >> testReversalCardMakesObtainCardDiscardACard [

	| aGame aSpaceship aSpaceship2 aCard aTileBuilder aBoard finishLine |
	finishLine := 20.
	aCard := ReversalCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship with: (OrderedCollection with: SpeedCard new with: SpeedCard new).
	aTileBuilder := TilesBuilder with: finishLine.
	aTileBuilder with: ObtainCard new at: 4.
	aBoard := Board
		          withSize: finishLine
		          andWormholeFrom: 8
		          to: 15
		          and: aTileBuilder build.
	aGame := GameBuilder new
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship2;
		         addBoard: aBoard;
		         addDice: (SequentialFixedDice onFaces: { 6. 4 });
		         build.

	aGame playRoundUsing: aCard of: aSpaceship to: 4.

	self assert: (aGame getCardsOf: aSpaceship2) size equals: 1
]

{ #category : 'tests' }
ReversalCardTest >> testReversalCardMakesWormholeExitLeadToTheEntryOfTheNextLap [

	| aGame aSpaceship aSpaceship2 aCard aBoard |
	aCard := ReversalCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship with: OrderedCollection new.
	aBoard := Board withSize: 20 andWormholeFrom: 3 to: 10.
	aGame := GameBuilder new
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship2;
		         addBoard: aBoard;
		         addDice: (SequentialFixedDice onFaces: { 1. 10 });
		         setLapsToWinTo: 3;
		         build.

	aGame playRoundUsing: aCard of: aSpaceship to: 10.

	self assert: (aGame getLapsCompletedOf: aSpaceship2) equals: 1.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 3
]

{ #category : 'tests' }
ReversalCardTest >> testReversalCardOnWormholeEntryOnFirstLapSendsSpaceshipToTheStartNotToNegative [
	| aGame aSpaceship aSpaceship2 aCard aBoard |
	aCard := ReversalCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship with: OrderedCollection new.
	aBoard := Board withSize: 20 andWormholeFrom: 3 to: 10.
	aGame := GameBuilder new
		addSpaceship: aSpaceship;
		addSpaceship: aSpaceship2;
		addBoard: aBoard;
		addDice: (SequentialFixedDice onFaces: { 1. 3 });
		setLapsToWinTo: 3;
		build.
	aGame playRoundUsing: aCard of: aSpaceship to: 3.
	self assert: (aGame getLapsCompletedOf: aSpaceship2) equals: 0.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 0
]

{ #category : 'tests' }
ReversalCardTest >> testReversalCardOnWormholeEntryOnSecondLapSendsSpaceshipToTheExitOfThePreviousLap [
	| aGame aSpaceship aSpaceship2 aCard aBoard |
	aCard := ReversalCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship with: OrderedCollection new.
	aBoard := Board withSize: 20 andWormholeFrom: 3 to: 10.
	aGame := GameBuilder new
		addSpaceship: aSpaceship;
		addSpaceship: aSpaceship2;
		addBoard: aBoard;
		addDice: (SequentialFixedDice onFaces: { 1. 20. 1. 3 });
		setLapsToWinTo: 3;
		build.
	aGame playRoundUsing: aCard of: aSpaceship to: 3.
	self assert: (aGame getLapsCompletedOf: aSpaceship2) equals: 1.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 0.
	aGame playRound.
	self assert: (aGame getLapsCompletedOf: aSpaceship2) equals: 0.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 10
]
