Class {
	#name : 'ProtectorCardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
ProtectorCardTest >> testCancelationCardUndoesProtectorCard [

	| aGame aSpaceship aSpaceship2 aSpaceship3 aCard aCancelationCard |
	aCard := ProtectorCard new.
	aCancelationCard := CancelationCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship with: OrderedCollection new.
	aSpaceship3 := Spaceship with: (OrderedCollection with: aCancelationCard).
	aGame := GameBuilder new
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship2;
		         addSpaceship: aSpaceship3;
		         addBoard: (Board withSize: 20 andWormholeFrom: 15 to: 18);
		         addDice: (SequentialFixedDice onFaces: { 1. 2. 3. 2. 1. 5. 4. 7 });
		         build.

	aGame playRoundUsing: aCard of: aSpaceship to: aSpaceship2.
	self assert: aGame numberOfActivePermanentCards equals: 1.

	aGame playInstant: aCancelationCard of: aSpaceship3 on: aCard.
	self assert: aGame numberOfActivePermanentCards equals: 0.

	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship) equals: 0.
	self assert: (aGame getShieldsOf: aSpaceship) equals: 2.
	self assert: (aGame getShieldsOf: aSpaceship2) equals: 3

]

{ #category : 'tests' }
ProtectorCardTest >> testProtectedSpaceshipCanBattleAgainstItsProtector [

	| aGame aSpaceship aSpaceship2 aCard |
	aCard := ProtectorCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship with: OrderedCollection new.
	aGame := GameBuilder new
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship2;
		         addBoard: (Board withSize: 20 andWormholeFrom: 15 to: 18);
		         addDice: (SequentialFixedDice onFaces: { 1. 3. 2. 5. 1. 4 });
		         build.

	aGame playRoundUsing: aCard of: aSpaceship to: aSpaceship2.
	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship) equals: 3.
	self assert: (aGame getShieldsOf: aSpaceship) equals: 3.
	self assert: (aGame getShieldsOf: aSpaceship2) equals: 2.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 4

]

{ #category : 'tests' }
ProtectorCardTest >> testSpaceshipCanHaveManyProtectorsAndTheFirstOneWithShieldsPays [

	| aGame aSpaceship aSpaceship2 aSpaceship3 aSpaceship4 aCard anotherCard |
	aCard := ProtectorCard new.
	anotherCard := ProtectorCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard with: anotherCard).
	aSpaceship2 := Spaceship basicNew
		               initializeWithPosition: 0
		               laps: 0
		               shields: 0
		               turnsPenalize: -1
		               cards: OrderedCollection new
		               velocity: 0
		               mercenaries: OrderedCollection new
		               owner: false
		               id: 'Nave-Protector-Sin-Escudos'
		               protectors: OrderedCollection new
		               protecteds: OrderedCollection new.
	aSpaceship3 := Spaceship with: OrderedCollection new.
	aSpaceship4 := Spaceship with: OrderedCollection new.
	aGame := GameBuilder new
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship4;
		         addSpaceship: aSpaceship3;
		         addSpaceship: aSpaceship2;
		         addBoard: (Board withSize: 20 andWormholeFrom: 15 to: 18);
		         addDice: (SequentialFixedDice onFaces: { 1. 2. 3. 3. 3. 3. 2. 1. 5. 4. 4 });
		         build.

	aGame playRoundUsing: aCard of: aSpaceship to: aSpaceship2.
	aGame playRoundUsing: anotherCard of: aSpaceship to: aSpaceship4.
	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship) equals: 0.
	self assert: (aGame getShieldsOf: aSpaceship) equals: 3.
	self assert: (aGame getShieldsOf: aSpaceship4) equals: 2

]

{ #category : 'tests' }
ProtectorCardTest >> testSpaceshipCanProtectManySpaceships [

	| aGame aSpaceship aSpaceship2 aSpaceship3 aSpaceship4 aCard anotherCard |
	aCard := ProtectorCard new.
	anotherCard := ProtectorCard new.
	aSpaceship := Spaceship with: (OrderedCollection with: aCard).
	aSpaceship2 := Spaceship with: OrderedCollection new.
	aSpaceship3 := Spaceship with: (OrderedCollection with: anotherCard).
	aSpaceship4 := Spaceship with: OrderedCollection new.
	aGame := GameBuilder new
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship3;
		         addSpaceship: aSpaceship2;
		         addSpaceship: aSpaceship4;
		         addBoard: (Board withSize: 20 andWormholeFrom: 15 to: 18);
		         addDice: (SequentialFixedDice onFaces: { 1. 2. 4. 6. 2. 3. 4. 4. 7. 1. 5. 5. 1. 5. 3. 3 });
		         build.

	aGame playRoundUsing: aCard of: aSpaceship to: aSpaceship2.
	aGame playRoundUsing: anotherCard of: aSpaceship3 to: aSpaceship2.
	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship) equals: 0.
	self assert: (aGame getPositionOf: aSpaceship3) equals: 0.
	self assert: (aGame getShieldsOf: aSpaceship) equals: 3.
	self assert: (aGame getShieldsOf: aSpaceship3) equals: 3.
	self assert: (aGame getShieldsOf: aSpaceship2) equals: 1

]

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
