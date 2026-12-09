namespace Autoprize

def PHttp11PipelineOrder1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 32 ∧ used + fieldLen ≤ 1024 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PHttp11PipelineOrder1ParseField f u = some u' → f ≤ 32 ∧ u' ≤ 1024 ∧ u ≤ u'

end Autoprize
