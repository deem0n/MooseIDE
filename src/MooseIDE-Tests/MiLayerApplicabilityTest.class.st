Class {
 #name : 'MiLayerApplicabilityTest',
 #superclass : 'TestCase',
 #category : 'MooseIDE-Tests',
 #package : 'MooseIDE-Tests'
}
{ #category : 'tests' }
MiLayerApplicabilityTest >> testRejectsModelsWithoutAnImplementation [
 | browser model |
 browser := MiLayerVisualizationBrowser new.
 model := MooseModel new.
 self assert: (MiLayerVisualizationModel findModelApplicableTo: model) isNil.
 self deny: (browser canFollowEntity: model).
 browser followEntity: model.
 self assert: browser specModel isNil
]
{ #category : 'tests' }
MiLayerApplicabilityTest >> testRejectsUnboundAndNonMooseInputs [
 | browser |
 browser := MiLayerVisualizationBrowser new.
 { nil. Object new. MooseEntity new } do: [ :entity |
   self deny: (browser canFollowEntity: entity).
   self shouldnt: [ browser followEntity: entity ] raise: Error ]
]
