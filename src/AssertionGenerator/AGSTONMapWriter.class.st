Class {
	#name : 'AGSTONMapWriter',
	#superclass : 'STONMapWriter',
	#category : 'AssertionGenerator-STON',
	#package : 'AssertionGenerator',
	#tag : 'STON'
}

{ #category : 'accessing' }
AGSTONMapWriter >> at: key put: value [

	(writer shouldSkipKey: key) ifTrue: [ ^ self ].
	super at: key put: value
]
