Class {
	#name : 'AGRectangleTest',
	#superclass : 'TestCase',
	#instVars : [
		'rect'
	],
	#category : 'AssertionGenerator-Examples-Tests-Tests',
	#package : 'AssertionGenerator-Examples-Tests',
	#tag : 'Tests'
}

{ #category : 'running' }
AGRectangleTest >> setUp [

	super setUp.
	rect := AGRectangle width: 4 height: 3
]

{ #category : 'tests' }
AGRectangleTest >> testArea [

	self assert: rect area equals: 12
]

{ #category : 'tests' }
AGRectangleTest >> testPerimeter [

	self assert: rect perimeter equals: 14
]

{ #category : 'tests' }
AGRectangleTest >> testSquare [

	self deny: rect isSquare.
	rect width: 5.
	rect height: 5.
	self assert: rect isSquare
]

{ #category : 'tests' }
AGRectangleTest >> testWidth [

	self assert: rect width equals: 4
]
