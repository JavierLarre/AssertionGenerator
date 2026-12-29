"
Simple FIFO queue used as an AssertionGenerator example.
"
Class {
	#name : 'AGQueue',
	#superclass : 'Object',
	#instVars : [
		'items'
	],
	#category : 'AssertionGenerator-Examples-Examples',
	#package : 'AssertionGenerator-Examples',
	#tag : 'Examples'
}

{ #category : 'removing' }
AGQueue >> dequeue [

	^ items removeFirst
]

{ #category : 'adding' }
AGQueue >> enqueue: anObject [

	items addLast: anObject
]

{ #category : 'initialization' }
AGQueue >> initialize [

	super initialize.
	items := OrderedCollection new
]

{ #category : 'testing' }
AGQueue >> isEmpty [

	^ items isEmpty
]

{ #category : 'accessing' }
AGQueue >> peek [

	^ items first
]

{ #category : 'accessing' }
AGQueue >> size [

	^ items size
]
