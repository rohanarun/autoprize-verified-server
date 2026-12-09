namespace Autoprize

def PDaneTlsa2014EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDaneTlsa2014EffectiveBody 1 cl = 0 ∧ PDaneTlsa2014EffectiveBody 0 cl = cl

end Autoprize
