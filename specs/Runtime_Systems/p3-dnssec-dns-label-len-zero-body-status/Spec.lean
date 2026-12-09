namespace Autoprize

def PDnsLabelLen4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnsLabelLen4EffectiveBody 1 cl = 0 ∧ PDnsLabelLen4EffectiveBody 0 cl = cl

end Autoprize
