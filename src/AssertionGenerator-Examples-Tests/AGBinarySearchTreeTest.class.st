Class {
	#name : 'AGBinarySearchTreeTest',
	#superclass : 'TestCase',
	#instVars : [
		'tree'
	],
	#category : 'AssertionGenerator-Examples-Tests-Tests',
	#package : 'AssertionGenerator-Examples-Tests',
	#tag : 'Tests'
}

{ #category : 'running' }
AGBinarySearchTreeTest >> setUp [

	super setUp.
	tree := AGBinarySearchTree new
]

{ #category : 'tests' }
AGBinarySearchTreeTest >> testDoesNotInclude [

	tree insert: 5.
	self deny: (tree includes: 4)
]

{ #category : 'tests' }
AGBinarySearchTreeTest >> testEmpty [

	self assert: tree isEmpty.
	self assert: tree size equals: 0
]

{ #category : 'tests' }
AGBinarySearchTreeTest >> testIncludes [

	tree insert: 5.
	tree insert: 3.
	tree insert: 7.
	self assert: (tree includes: 5).
	self assert: (tree includes: 3).
	self assert: (tree includes: 7)
]

{ #category : 'tests' }
AGBinarySearchTreeTest >> testInsert [

	tree insert: 5.
	self assert: tree size equals: 1
]
