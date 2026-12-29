Class {
	#name : 'AGStackTest',
	#superclass : 'TestCase',
	#instVars : [
		'stack'
	],
	#category : 'AssertionGenerator-Examples-Tests-Tests',
	#package : 'AssertionGenerator-Examples-Tests',
	#tag : 'Tests'
}

{ #category : 'running' }
AGStackTest >> setUp [

	super setUp.
	stack := AGStack new
]

{ #category : 'tests' }
AGStackTest >> testEmpty [

	self assert: stack isEmpty
]

{ #category : 'tests' }
AGStackTest >> testPushPop [

	stack push: 1.
	stack push: 2.
	self assert: stack pop equals: 2.
	self assert: stack pop equals: 1
]

{ #category : 'tests' }
AGStackTest >> testSize [

	stack push: 1.
	stack push: 2.
	self assert: stack size equals: 2
]

{ #category : 'tests' }
AGStackTest >> testTop [

	stack push: 9.
	self assert: stack top equals: 9
]
