Class {
	#name : 'MiMetaBrowserRegressionTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [ 'browser' ],
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'running' }
MiMetaBrowserRegressionTest >> tearDown [
	browser ifNotNil: [ browser withWindowDo: [ :window | window close ] ].
	super tearDown
]

{ #category : 'tests' }
MiMetaBrowserRegressionTest >> testOpeningPreservesPresenterProperties [
	browser := MiMetaBrowser openForTests: application.
	self assert: browser properties isDictionary.
	self shouldnt: [ browser hasInitialPosition ] raise: Error.
	self assert: (browser instVarNamed: 'propertiesNotebook') class equals: SpNotebookPresenter
]

{ #category : 'tests' }
MiMetaBrowserRegressionTest >> testFollowSmalltalkMetamodel [
	| model |
	model := FamixStModel new.
	model newClassNamed: 'Example'.
	browser := MiMetaBrowser openForTests: application.
	browser followEntity: model.
	self assert: browser miSelectedItem identicalTo: model metadescription.
	self assert: browser properties isDictionary
]
