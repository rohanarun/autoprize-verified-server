namespace Autoprize

def PDoqRfc9250Stream4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDoqRfc9250Stream4EffectiveBody 1 cl = 0 ∧ PDoqRfc9250Stream4EffectiveBody 0 cl = cl

end Autoprize
