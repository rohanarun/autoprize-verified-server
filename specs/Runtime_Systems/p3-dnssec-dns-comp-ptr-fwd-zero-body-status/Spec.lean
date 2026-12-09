namespace Autoprize

def PDnsCompPtrFwd4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnsCompPtrFwd4EffectiveBody 1 cl = 0 ∧ PDnsCompPtrFwd4EffectiveBody 0 cl = cl

end Autoprize
