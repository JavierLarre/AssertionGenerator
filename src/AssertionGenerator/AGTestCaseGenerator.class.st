"
I generate the assertions' code for a new test case based on the present in the suite, using the differences between the snapshots
"
Class {
	#name : 'AGTestCaseGenerator',
	#superclass : 'Object',
	#instVars : [
		'snapshotDifference'
	],
	#category : 'AssertionGenerator-Assertions',
	#package : 'AssertionGenerator',
	#tag : 'Assertions'
}

{ #category : 'api' }
AGTestCaseGenerator class >> generateTest: aDifference [

	self new
		snapshotDifference: aDifference;
		generateAsserts
]

{ #category : 'api' }
AGTestCaseGenerator class >> generateTests: differences [

	differences do: [ :difference | self generateTest: difference ]
]

{ #category : 'formatting' }
AGTestCaseGenerator >> accessorsFor: aVariableSequence [

	^ self accessorsFor: aVariableSequence allButFirst variable: aVariableSequence first
]

{ #category : 'private' }
AGTestCaseGenerator >> accessorsFor: accessorCollection variable: aSymbol [

	accessorCollection ifEmpty: [ ^ aSymbol ].
	^ self accessorsFor: accessorCollection allButFirst variable: ('({1} instVarNamed: #{2})' format: {
				   aSymbol.
				   accessorCollection first })
]

{ #category : 'accessing' }
AGTestCaseGenerator >> assertCodeFrom: aSuggestedAssertion [

	^ aSuggestedAssertion snapshotDifference isDifferentSpecies
		  ifTrue: [
		  self format: self classAssertFormat 
				with: aSuggestedAssertion variables 
				and: aSuggestedAssertion variableValue class ]
		  ifFalse: [ 
			self format: self valueAssertFormat 
				with: aSuggestedAssertion variables 
				and: aSuggestedAssertion variableValue ]
]

{ #category : 'accessing' }
AGTestCaseGenerator >> assertsCode [

	self suggestedAssertions children ifEmpty: [ ^ Array new ].
	^ self suggestedAssertions leafs collect: [ :suggestedAssertion |
		  self assertCodeFrom: suggestedAssertion ]
]

{ #category : 'accessing' }
AGTestCaseGenerator >> classAssertFormat [

	^ 'self assert: {actual} class equals: {expected}'
]

{ #category : 'formatting' }
AGTestCaseGenerator >> format: anAssertString with: aVariableSequence and: aValue [

	^ anAssertString format: (Dictionary newFrom: {
		   (#actual -> (self accessorsFor: aVariableSequence)).
		   (#expected -> aValue storeString) })
]

{ #category : 'api' }
AGTestCaseGenerator >> generateAsserts [

	self testCase class compile: self sourceCode 
]

{ #category : 'accessing' }
AGTestCaseGenerator >> methodNode [

	^ Smalltalk compiler
		  isScripting: true;
		  parse: ('.' join: self assertsCode)
]

{ #category : 'accessing' }
AGTestCaseGenerator >> snapshotDifference [

	^ snapshotDifference
]

{ #category : 'accessing' }
AGTestCaseGenerator >> snapshotDifference: anObject [

	snapshotDifference := anObject
]

{ #category : 'accessing' }
AGTestCaseGenerator >> sourceCode [

	| ast |
	ast := self testCaseParseTree.

	ast selector: self suggestedAssertName.
	ast body addNodes: self methodNode statements.
	^ ast formattedCode
]

{ #category : 'accessing' }
AGTestCaseGenerator >> suggestedAssertName [

	^ self testCase selector , 'SuggestedFrom' , snapshotDifference mutation operator class name
]

{ #category : 'accessing' }
AGTestCaseGenerator >> suggestedAssertions [

	^ AGSuggestedAssertions new
		  snapshotDifference: snapshotDifference;
		  yourself 
]

{ #category : 'accessing' }
AGTestCaseGenerator >> testCase [

	^ snapshotDifference sender
]

{ #category : 'accessing' }
AGTestCaseGenerator >> testCaseParseTree [

	^ self testCase class parseTreeForSelector: self testCase selector
]

{ #category : 'accessing' }
AGTestCaseGenerator >> valueAssertFormat [

	^ 'self assert: {actual} equals: {expected}'
]
