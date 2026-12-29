"
Simple binary search tree used as an AssertionGenerator example.
"
Class {
	#name : 'AGBinarySearchTree',
	#superclass : 'Object',
	#instVars : [
		'root',
		'count'
	],
	#category : 'AssertionGenerator-Examples-Examples',
	#package : 'AssertionGenerator-Examples',
	#tag : 'Examples'
}

{ #category : 'testing' }
AGBinarySearchTree >> includes: anObject [

	^ root ifNil: [ false ] ifNotNil: [ root includes: anObject ]
]

{ #category : 'initialization' }
AGBinarySearchTree >> initialize [

	super initialize.
	root := nil.
	count := 0
]

{ #category : 'adding' }
AGBinarySearchTree >> insert: anObject [

	root ifNil: [ root := AGBSTNode value: anObject ] ifNotNil: [ root insert: anObject ].
	count := count + 1
]

{ #category : 'testing' }
AGBinarySearchTree >> isEmpty [

	^ root isNil
]

{ #category : 'accessing' }
AGBinarySearchTree >> size [

	^ count
]
