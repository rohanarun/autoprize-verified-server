namespace Autoprize

def PDnsQnameLen4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnsQnameLen4EffectiveBody 1 cl = 0 ∧ PDnsQnameLen4EffectiveBody 0 cl = cl

end Autoprize
