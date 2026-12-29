"
Node in the example binary search tree.
"
Class {
	#name : 'AGBSTNode',
	#superclass : 'Object',
	#instVars : [
		'value',
		'left',
		'right'
	],
	#category : 'AssertionGenerator-Examples-Examples',
	#package : 'AssertionGenerator-Examples',
	#tag : 'Examples'
}

{ #category : 'instance creation' }
AGBSTNode class >> value: anObject [

	^ self new
		  value: anObject;
		  yourself
]

{ #category : 'testing' }
AGBSTNode >> includes: anObject [

	anObject = value ifTrue: [ ^ true ].
	^ anObject < value
		  ifTrue: [ left ifNil: [ false ] ifNotNil: [ left includes: anObject ] ]
		  ifFalse: [ right ifNil: [ false ] ifNotNil: [ right includes: anObject ] ]
]

{ #category : 'adding' }
AGBSTNode >> insert: anObject [

	anObject < value
		ifTrue: [ left ifNil: [ left := self class value: anObject ] ifNotNil: [ left insert: anObject ] ]
		ifFalse: [ right ifNil: [ right := self class value: anObject ] ifNotNil: [ right insert: anObject ] ]
]

{ #category : 'evaluating' }
AGBSTNode >> value [

	^ value
]

{ #category : 'accessing' }
AGBSTNode >> value: anObject [

	value := anObject
]
