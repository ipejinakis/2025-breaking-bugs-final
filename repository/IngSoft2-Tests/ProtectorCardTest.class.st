Class {
	#name : 'ProtectorCardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
ProtectorCardTest >> testWhenProtectedSpaceshipLosesABattleItsProtectorLosesTheShield [

	| aGame aSpaceship aSpaceship2 aSpaceship3 aCard |
	aCard := ProtectorCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship with: OrderedCollection new.
	aSpaceship3 := Spaceship with: OrderedCollection new.
	aGame := GameBuilder new
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship2;
		         addSpaceship: aSpaceship3;
		         addBoard: (Board withSize: 20 andWormholeFrom: 15 to: 18);
		         addDice: (SequentialFixedDice onFaces: { 1. 2. 3. 2. 1. 5. 4. 7 });
		         build.

	aGame playRoundUsing: aCard of: aSpaceship to: aSpaceship2.
	self assert: aGame numberOfActivePermanentCards equals: 1.

	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship) equals: 0.
	self assert: (aGame getShieldsOf: aSpaceship) equals: 3.
	self assert: (aGame getShieldsOf: aSpaceship2) equals: 2

]

{ #category : 'tests' }
ProtectorCardTest >> testWhenProtectorIsPenalizedTheProtectedSpaceshipLosesItsOwnShield [

	| aGame aSpaceship aSpaceship2 aSpaceship3 aCard |
	aCard := ProtectorCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship basicNew
		               initializeWithPosition: 0
		               laps: 0
		               shields: 1
		               turnsPenalize: -1
		               cards: OrderedCollection new
		               velocity: 0
		               mercenaries: OrderedCollection new
		               owner: false
		               id: 'Nave-Protector'
		               protectors: OrderedCollection new
		               protecteds: OrderedCollection new.
	aSpaceship3 := Spaceship with: OrderedCollection new.
	aGame := GameBuilder new
		         addSpaceship: aSpaceship2;
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship3;
		         addBoard: (Board withSize: 20 andWormholeFrom: 15 to: 18);
		         addDice: (SequentialFixedDice onFaces: { 2. 1. 3. 4. 2. 1. 5. 7. 10. 1. 5. 3 });
		         build.

	aGame playRoundUsing: aCard of: aSpaceship to: aSpaceship2.
	aGame playRound.
	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship) equals: 0.
	self assert: (aGame getShieldsOf: aSpaceship) equals: 2.
	self assert: (aGame getShieldsOf: aSpaceship2) equals: 0

]

{ #category : 'tests' }
ProtectorCardTest >> testWhenProtectorRunsOutOfShieldsItGoesBackToTheStartAndIsPenalized [

	| aGame aSpaceship aSpaceship2 aSpaceship3 aCard |
	aCard := ProtectorCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship basicNew
		               initializeWithPosition: 0
		               laps: 0
		               shields: 1
		               turnsPenalize: -1
		               cards: OrderedCollection new
		               velocity: 0
		               mercenaries: OrderedCollection new
		               owner: false
		               id: 'Nave-Protector'
		               protectors: OrderedCollection new
		               protecteds: OrderedCollection new.
	aSpaceship3 := Spaceship with: OrderedCollection new.
	aGame := GameBuilder new
		         addSpaceship: aSpaceship2;
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship3;
		         addBoard: (Board withSize: 20 andWormholeFrom: 15 to: 18);
		         addDice: (SequentialFixedDice onFaces: { 2. 1. 3. 4. 2. 1. 5. 7 });
		         build.

	aGame playRoundUsing: aCard of: aSpaceship to: aSpaceship2.
	aGame playRound.

	self assert: (aGame getShieldsOf: aSpaceship) equals: 3.
	self assert: (aGame getShieldsOf: aSpaceship2) equals: 0.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 0.

	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship2) equals: 0

]
