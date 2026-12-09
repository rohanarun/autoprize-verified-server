namespace Autoprize

def PDaneTlsa3114EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDaneTlsa3114EffectiveBody 1 cl = 0 ∧ PDaneTlsa3114EffectiveBody 0 cl = cl

end Autoprize
