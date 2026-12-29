Class {
	#name : 'AGSTONWriteGuard',
	#superclass : 'Object',
	#instVars : [
		'writer',
		'pendingSeparator',
		'wroteEntry',
		'checked',
		'inProgress'
	],
	#category : 'AssertionGenerator-STON',
	#package : 'AssertionGenerator',
	#tag : 'STON'
}

{ #category : 'instance creation' }
AGSTONWriteGuard class >> on: anAGSTONWriter [

	^ self new
		  writer: anAGSTONWriter;
		  yourself
]

{ #category : 'private - container state' }
AGSTONWriteGuard >> beginContainer [

	| state |
	state := Array with: pendingSeparator with: wroteEntry.
	pendingSeparator := nil.
	wroteEntry := false.
	^ state
]

{ #category : 'evaluating' }
AGSTONWriteGuard >> canWrite: aValue [

	| canWrite probeWriter |
	(checked includesKey: aValue) ifTrue: [ ^ checked at: aValue ].
	(inProgress includes: aValue) ifTrue: [ ^ true ].
	inProgress add: aValue.
	canWrite := [
		          [
			          probeWriter := writer probeWriter.
			          probeWriter nextPutUnchecked: aValue.
			          true ]
			          on: STONWriterError
			          do: [ false ] ] ensure: [ inProgress remove: aValue ].
	checked at: aValue put: canWrite.
	^ canWrite
]

{ #category : 'private - separators' }
AGSTONWriteGuard >> deferSeparator: aKind [

	pendingSeparator := aKind
]

{ #category : 'private - separators' }
AGSTONWriteGuard >> discardSeparator [

	pendingSeparator := nil
]

{ #category : 'private - separators' }
AGSTONWriteGuard >> emitSeparator [

	| kind |
	kind := pendingSeparator.
	pendingSeparator := nil.
	kind ifNil: [ ^ self ].
	wroteEntry ifFalse: [ ^ self ].
	kind == #list ifTrue: [ ^ writer emitListSeparator ].
	kind == #shortList ifTrue: [ ^ writer emitShortListSeparator ].
	kind == #map ifTrue: [ ^ writer emitMapSeparator ]
]

{ #category : 'private - container state' }
AGSTONWriteGuard >> endContainer: state [

	pendingSeparator := state first.
	wroteEntry := state second
]

{ #category : 'writing' }
AGSTONWriteGuard >> guardValue: aValue do: aBlock [

	writer level = 0 ifTrue: [ ^ aBlock value ].
	(self canWrite: aValue) ifFalse: [
		self discardSeparator.
		^ false ].
	self emitSeparator.
	aBlock value.
	wroteEntry := true.
	^ true
]

{ #category : 'initialization' }
AGSTONWriteGuard >> initialize [

	super initialize.
	self reset
]

{ #category : 'initialization' }
AGSTONWriteGuard >> reset [

	pendingSeparator := nil.
	wroteEntry := false.
	checked := IdentityDictionary new.
	inProgress := IdentitySet new
]

{ #category : 'accessing' }
AGSTONWriteGuard >> writer: anAGSTONWriter [

	writer := anAGSTONWriter
]
