"
Simple LIFO stack used as an AssertionGenerator example.
"
Class {
	#name : 'AGStack',
	#superclass : 'Object',
	#instVars : [
		'items'
	],
	#category : 'AssertionGenerator-Examples-Examples',
	#package : 'AssertionGenerator-Examples',
	#tag : 'Examples'
}

{ #category : 'initialization' }
AGStack >> initialize [

	super initialize.
	items := OrderedCollection new
]

{ #category : 'testing' }
AGStack >> isEmpty [

	^ items isEmpty
]

{ #category : 'removing' }
AGStack >> pop [

	^ items removeLast
]

{ #category : 'adding' }
AGStack >> push: anObject [

	items addLast: anObject
]

{ #category : 'accessing' }
AGStack >> size [

	^ items size
]

{ #category : 'accessing' }
AGStack >> top [

	^ items last
]
