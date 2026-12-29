"
I serialize objects for snapshots, handling cases where an object cannot be serialized. `AGSTONWriter>>#maxLevel:` is used for controling the recursion depth of serializing objects composed of objects.
"
Class {
	#name : 'AGSTONWriter',
	#superclass : 'STONWriter',
	#instVars : [
		'blacklist',
		'maxLevel',
		'writeGuard'
	],
	#category : 'AssertionGenerator-STON',
	#package : 'AssertionGenerator',
	#tag : 'STON'
}

{ #category : 'accessing' }
AGSTONWriter >> blacklist: anObject [

	blacklist := anObject asSet collect: [ :each | each asSymbol ]
]

{ #category : 'private' }
AGSTONWriter >> emitListSeparator [

	^ super listElementSeparator
]

{ #category : 'private' }
AGSTONWriter >> emitMapSeparator [

	^ super mapElementSeparator
]

{ #category : 'private' }
AGSTONWriter >> emitShortListSeparator [

	^ super shortListElementSeparator
]

{ #category : 'private' }
AGSTONWriter >> encodeKey: key value: value [

	^ writeGuard guardValue: value do: [ super encodeKey: key value: value ]
]

{ #category : 'writing' }
AGSTONWriter >> encodeList: elements [

	| state |
	state := writeGuard beginContainer.
	[ super encodeList: elements ] ensure: [ writeGuard endContainer: state ]
]

{ #category : 'writing' }
AGSTONWriter >> encodeMap: pairs [

	| state |
	state := writeGuard beginContainer.
	[ super encodeMap: pairs ] ensure: [ writeGuard endContainer: state ]
]

{ #category : 'private' }
AGSTONWriter >> indentedDo: block [

	level := level + 1.
	[ level < maxLevel ifTrue: [ block value ] ] ensure: [ level := level - 1 ]
]

{ #category : 'initialization' }
AGSTONWriter >> initialize [

	super initialize.
	blacklist := Set with: #expectedFails.
	maxLevel := 3.
	writeGuard := AGSTONWriteGuard on: self
]

{ #category : 'writing' }
AGSTONWriter >> is: anInstVar notSerializableIn: anObject [

	| object |
	object := anObject instVarNamed: anInstVar.
	^ (self isSerializable: object) not
]

{ #category : 'evaluating' }
AGSTONWriter >> isSerializable: anObject [

	anObject class isVariable ifTrue: [ ^ false ].
	[ STON toString: anObject ]
		on: STONWriterError
		do: [ ^ false ].
	^ true
]

{ #category : 'private' }
AGSTONWriter >> level [

	^ level
]

{ #category : 'private' }
AGSTONWriter >> level: anInteger [

	level := anInteger
]

{ #category : 'private' }
AGSTONWriter >> listElementSeparator [

	writeGuard deferSeparator: #list
]

{ #category : 'private' }
AGSTONWriter >> mapElementSeparator [

	writeGuard deferSeparator: #map
]

{ #category : 'accessing' }
AGSTONWriter >> maxLevel: aNumber [

	maxLevel := aNumber
]

{ #category : 'public' }
AGSTONWriter >> nextPut: anObject [

	level = 0 ifTrue: [ self reset ].
	^ writeGuard guardValue: anObject do: [ super nextPut: anObject ]
]

{ #category : 'private' }
AGSTONWriter >> nextPutUnchecked: anObject [

	^ super nextPut: anObject
]

{ #category : 'private' }
AGSTONWriter >> objects: anIdentityDictionary [

	objects := anIdentityDictionary
]

{ #category : 'private' }
AGSTONWriter >> probeWriter [

	| probe |
	probe := self class new
		         on: (WriteStream on: String new);
		         blacklist: blacklist;
		         maxLevel: maxLevel;
		         prettyPrint: prettyPrint;
		         newLine: newLine;
		         asciiOnly: asciiOnly;
		         jsonMode: jsonMode;
		         keepNewLines: keepNewLines;
		         referencePolicy: referencePolicy;
		         yourself.
	probe writeGuard: (AGSTONWriteGuard on: probe).
	probe objects: objects copy.
	probe level: (level max: 1).
	^ probe
]

{ #category : 'initialization' }
AGSTONWriter >> reset [

	super reset.
	writeGuard reset
]

{ #category : 'private' }
AGSTONWriter >> shortListElementSeparator [

	writeGuard deferSeparator: #shortList
]

{ #category : 'private' }
AGSTONWriter >> shouldSkipKey: aKey [

	^ blacklist includes: aKey asSymbol
]

{ #category : 'accessing' }
AGSTONWriter >> writeGuard [

	^ writeGuard
]

{ #category : 'accessing' }
AGSTONWriter >> writeGuard: aGuard [

	writeGuard := aGuard
]

{ #category : 'writing' }
AGSTONWriter >> writeObject: anObject streamMap: block [

	| state |
	state := writeGuard beginContainer.
	[ super writeObject: anObject streamMap: [ :originalMapWriter | block value: (AGSTONMapWriter on: self) ] ] ensure: [
		writeGuard endContainer: state ]
]
