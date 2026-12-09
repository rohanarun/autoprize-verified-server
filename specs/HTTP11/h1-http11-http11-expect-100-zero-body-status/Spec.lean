namespace Autoprize

def PHttp11Expect1004EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PHttp11Expect1004EffectiveBody 1 cl = 0 ∧ PHttp11Expect1004EffectiveBody 0 cl = cl

end Autoprize
