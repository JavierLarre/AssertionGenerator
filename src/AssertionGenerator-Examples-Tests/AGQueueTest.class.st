Class {
	#name : 'AGQueueTest',
	#superclass : 'TestCase',
	#instVars : [
		'queue'
	],
	#category : 'AssertionGenerator-Examples-Tests-Tests',
	#package : 'AssertionGenerator-Examples-Tests',
	#tag : 'Tests'
}

{ #category : 'running' }
AGQueueTest >> setUp [

	super setUp.
	queue := AGQueue new
]

{ #category : 'tests' }
AGQueueTest >> testEmpty [

	self assert: queue isEmpty
]

{ #category : 'tests' }
AGQueueTest >> testEnqueueDequeue [

	queue enqueue: 1.
	queue enqueue: 2.
	self assert: queue dequeue equals: 1.
	self assert: queue dequeue equals: 2
]

{ #category : 'tests' }
AGQueueTest >> testPeek [

	queue enqueue: 7.
	self assert: queue peek equals: 7
]

{ #category : 'tests' }
AGQueueTest >> testSize [

	queue enqueue: 1.
	queue enqueue: 2.
	queue enqueue: 3.
	self assert: queue size equals: 3
]
