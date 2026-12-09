namespace Autoprize

def PHttp11ClTeConflict4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PHttp11ClTeConflict4EffectiveBody 1 cl = 0 ∧ PHttp11ClTeConflict4EffectiveBody 0 cl = cl

end Autoprize
