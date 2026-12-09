namespace Autoprize

def PHttp11BareLf4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PHttp11BareLf4EffectiveBody 1 cl = 0 ∧ PHttp11BareLf4EffectiveBody 0 cl = cl

end Autoprize
