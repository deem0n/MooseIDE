"
I am a visualization that is used to partition a model into layers and show the links between layers.
Accepted entities: a moose object, the model is accessed from it.

The model that is propagated should have a description model that specifies the structure of the visualization.
This is done programmaticaly by subclassing the class MiLayerVisualizationModel.
"
Class {
	#name : 'MiLayerVisualizationBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'visualization'
	],
	#category : 'MooseIDE-LayerVisualization-Presenters',
	#package : 'MooseIDE-LayerVisualization',
	#tag : 'Presenters'
}

{ #category : 'accessing' }
MiLayerVisualizationBrowser class >> defaultPreferredExtent [

	^ self currentWorld extent
]

{ #category : 'world menu' }
MiLayerVisualizationBrowser class >> menuCommandOn: aBuilder [
	
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiLayerVisualizationBrowser class >> menuItem [

	^ #MiLayerVisualizationBrowser
]

{ #category : 'world menu' }
MiLayerVisualizationBrowser class >> menuPriority [

	^ self menuVisualizationToolsPriority + 1
]

{ #category : 'world menu' }
MiLayerVisualizationBrowser class >> title [

	^ 'Layer visualization'
]

{ #category : 'testing' }
MiLayerVisualizationBrowser >> canFollowEntity: anObject [
	^ (self visualizationModelClassFor: anObject) notNil
]

{ #category : 'layout' }
MiLayerVisualizationBrowser >> defaultLayout [

	^ SpBoxLayout newTopToBottom
		  add: visualization;
		  yourself
]

{ #category : 'actions' }
MiLayerVisualizationBrowser >> followEntity: anEntity [
	| modelClass |
	modelClass := self visualizationModelClassFor: anEntity.
	modelClass ifNil: [ ^ self ].
	super followEntity: anEntity.
	specModel := modelClass new browser: self; yourself.
	specModel followEntity: anEntity
]

{ #category : 'testing' }
MiLayerVisualizationBrowser >> hasSettings [

	^ false
]

{ #category : 'initialization' }
MiLayerVisualizationBrowser >> initializePresenters [

	visualization := self instantiate: MiLayerVisualization
]

{ #category : 'accessing' }
MiLayerVisualizationBrowser >> miSelectedItem [

	^ nil
]

{ #category : 'actions' }
MiLayerVisualizationBrowser >> runVisualization [

	visualization run
]

{ #category : 'testing' }
MiLayerVisualizationBrowser >> visualizationModelClassFor: anObject [
	| model |
	anObject isMooseObject ifFalse: [ ^ nil ].
	model := anObject isMooseModel ifTrue: [ anObject ] ifFalse: [ anObject mooseModel ].
	model ifNil: [ ^ nil ].
	^ MiLayerVisualizationModel findModelApplicableTo: model
]
