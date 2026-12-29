"
Simple rectangle used as an AssertionGenerator example.
"
Class {
	#name : 'AGRectangle',
	#superclass : 'Object',
	#instVars : [
		'width',
		'height'
	],
	#category : 'AssertionGenerator-Examples-Examples',
	#package : 'AssertionGenerator-Examples',
	#tag : 'Examples'
}

{ #category : 'instance creation' }
AGRectangle class >> width: aWidth height: aHeight [

	^ self new
		  width: aWidth;
		  height: aHeight;
		  yourself
]

{ #category : 'calculations' }
AGRectangle >> area [

	^ width * height
]

{ #category : 'accessing' }
AGRectangle >> height [

	^ height
]

{ #category : 'accessing' }
AGRectangle >> height: aNumber [

	height := aNumber
]

{ #category : 'initialization' }
AGRectangle >> initialize [

	super initialize.
	width := 0.
	height := 0
]

{ #category : 'testing' }
AGRectangle >> isSquare [

	^ width = height
]

{ #category : 'calculations' }
AGRectangle >> perimeter [

	^ 2 * (width + height)
]

{ #category : 'accessing' }
AGRectangle >> width [

	^ width
]

{ #category : 'accessing' }
AGRectangle >> width: aNumber [

	width := aNumber
]
