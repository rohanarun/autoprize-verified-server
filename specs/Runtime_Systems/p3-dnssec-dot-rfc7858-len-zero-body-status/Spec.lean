namespace Autoprize

def PDotRfc7858Len4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDotRfc7858Len4EffectiveBody 1 cl = 0 ∧ PDotRfc7858Len4EffectiveBody 0 cl = cl

end Autoprize
