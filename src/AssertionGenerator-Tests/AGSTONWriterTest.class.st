"
A MDSTONWriterTest is a test class for testing the behavior of MDSTONWriter
"
Class {
	#name : 'AGSTONWriterTest',
	#superclass : 'TestCase',
	#instVars : [
		'writer'
	],
	#category : 'AssertionGenerator-Tests-STON',
	#package : 'AssertionGenerator-Tests',
	#tag : 'STON'
}

{ #category : 'tests' }
AGSTONWriterTest >> assertSerialized: anObject equals: aString [

	| serialized |
	serialized := self serialized: anObject.
	self assert: serialized equals: aString
]

{ #category : 'tests' }
AGSTONWriterTest >> serialized: anObject [

	^ String streamContents: [ :stream |
			  writer
				  on: stream;
				  nextPut: anObject ]
]

{ #category : 'running' }
AGSTONWriterTest >> setUp [
	super setUp.

	writer := AGSTONWriter new
]

{ #category : 'tests' }
AGSTONWriterTest >> testBlacklistedVariablesArentWritten [

	| serializedBank bank blacklist |
	blacklist := { #owner } asSet.
	writer blacklist: blacklist.
	bank := AGBankAccount new
		        owner: 'blacklist';
		        yourself.

	serializedBank := String streamContents: [ :stream |
			                  writer
				                  on: stream;
				                  nextPut: bank ].

	self assert: serializedBank equals: 'AGBankAccount{#funds:0}'
]

{ #category : 'tests' }
AGSTONWriterTest >> testGuardCanWriteValue [

	self deny: (writer writeGuard canWrite: [ ]).
	self assert: (writer writeGuard canWrite: 0).
	self assert: (writer writeGuard canWrite: {
		 1.
		 [ ] }).
	self assert: (writer writeGuard canWrite: (Dictionary new
		  at: #a put: [ ];
		  yourself))
]

{ #category : 'tests' }
AGSTONWriterTest >> testGuardHandlesCycles [

	| bank |
	bank := AGBankAccount new.
	bank owner: bank.
	self assert: (writer writeGuard canWrite: bank).
	self assert: (self serialized: bank) equals: 'AGBankAccount{#owner:@1,#funds:0}'
]

{ #category : 'tests' }
AGSTONWriterTest >> testMaxLevel [

	writer maxLevel: 0.
	self assertSerialized: AGBankAccount new equals: 'AGBankAccount{}'
]

{ #category : 'tests' }
AGSTONWriterTest >> testNestedObjectSerializationRestoresBlacklistedVariables [
	| outer inner |
	writer blacklist: { #funds } asSet.
	inner := AGBankAccount withFunds: 1.
	outer := AGBankAccount withFunds: 2.
	outer owner: inner.
	self serialized: outer.
	self assert: outer balance equals: 2.
	self assert: inner balance equals: 1
]

{ #category : 'tests' }
AGSTONWriterTest >> testNullifiesUnserializableNestedValues [
	| bank owner serialized |
	owner := Dictionary with: #closure -> [ ].
	bank := AGBankAccount withFunds: 5.
	bank owner: owner.
	serialized := self serialized: bank.
	self assert: (AGSTON fromString: serialized) balance equals: 5.
	self assert: bank owner equals: owner.
	self assert: bank balance equals: 5
]

{ #category : 'tests' }
AGSTONWriterTest >> testOnlySkipsClosures [

	| bankAccount |
	bankAccount := AGBankAccount new
		               owner: (AGBankAccount new
				                owner: [ ];
				                yourself);
		               yourself.
	self assertSerialized: bankAccount equals: 'AGBankAccount{#owner:AGBankAccount{#funds:0},#funds:0}'
]

{ #category : 'tests' }
AGSTONWriterTest >> testRestoresIndentationLevelWhenSerializationFails [
	| bank |
	bank := AGBankAccount withFunds: 3.
	writer maxLevel: 2.
	[ writer indentedDo: [ STONWriterError signal: 'this shouldnt alter level internally' ] ]
		on: STONWriterError do: [ ].
	self assertSerialized: bank equals: 'AGBankAccount{#owner:'''',#funds:3}'
]

{ #category : 'tests' }
AGSTONWriterTest >> testRestoresVariablesWhenSerializationFails [
	| bank |
	bank := AGBankAccount withFunds: 42.
	writer blacklist: { #funds } asSet.
	writer jsonMode: true.
	self should: [ self serialized: bank ] raise: STONWriterError.
	self assert: bank balance equals: 42.
	self assert: bank owner equals: ''
]

{ #category : 'tests' }
AGSTONWriterTest >> testSkipsClosures [

	| bankAccount |
	bankAccount := AGBankAccount new
		               owner: [ ];
		               yourself.
	self assert: (writer is: #owner notSerializableIn: bankAccount ).
	self deny: (writer is: #funds notSerializableIn: bankAccount ).
	self assertSerialized: bankAccount equals: 'AGBankAccount{#funds:0}'.
	self should: [ self serialized: [ ] ] raise: STONWriterError
]

{ #category : 'tests' }
AGSTONWriterTest >> testSkipsClosuresInLists [

	self
		assertSerialized: {
			1.
			[ ].
			2.
			{
				3.
				[ ] } }
		equals: '[1,2,[3]]'
]

{ #category : 'tests' }
AGSTONWriterTest >> testSkipsClosuresOnCollections [

	| dict ordered |
	dict := Dictionary new
		        at: 1 put: [ ];
		        at: 2 put: 42;
		        yourself.
	ordered := OrderedDictionary new
		           at: #a put: [ ];
		           at: #b put: 7;
		           yourself.
	self assertSerialized: dict equals: '{2:42}'.
	self assertSerialized: ordered equals: 'OrderedDictionary{#b:7}'
]

{ #category : 'tests' }
AGSTONWriterTest >> testSubclassesAreAlsoAffected [

	| serializedBank blacklist |
	blacklist := { #testSelector } asSet.
	writer blacklist: blacklist.

	serializedBank := self serialized: self copy.

	self deny: (serializedBank includesSubstring: '#testSubclassesAreAlsoAffected')
]
