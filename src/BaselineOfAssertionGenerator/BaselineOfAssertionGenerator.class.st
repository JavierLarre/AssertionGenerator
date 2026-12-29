Class {
	#name : 'BaselineOfAssertionGenerator',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfAssertionGenerator',
	#package : 'BaselineOfAssertionGenerator'
}

{ #category : 'baselines' }
BaselineOfAssertionGenerator >> baseline: spec [

	spec for: #common do: [
		spec baseline: 'MuTalk' with: [ spec repository: 'github://pharo-contributions/mutalk/src' ].

		spec
			package: #AssertionGenerator with: [ spec requires: #( 'MuTalk' ) ];
			package: #'AssertionGenerator-Examples' with: [ spec requires: #(  ) ];
			package: #'AssertionGenerator-Examples-Tests' with: [ spec requires: #( 'AssertionGenerator-Examples' ) ];
			package: #'AssertionGenerator-Tests' with: [
				spec requires: #( 'AssertionGenerator' 'AssertionGenerator-Examples' 'AssertionGenerator-Examples-Tests'
					   'MuTalk' ) ].
		spec
			group: 'Core' with: #( 'AssertionGenerator' );
			group: 'Examples' with: #( 'AssertionGenerator-Examples' 'AssertionGenerator-Examples-Tests' );
			group: 'Tests'
			with: #( 'AssertionGenerator' 'AssertionGenerator-Examples' 'AssertionGenerator-Examples-Tests'
				   'AssertionGenerator-Tests' );
			group: 'default'
			with: #( 'AssertionGenerator' 'AssertionGenerator-Examples' 'AssertionGenerator-Examples-Tests'
				   'AssertionGenerator-Tests' ) ]
]
