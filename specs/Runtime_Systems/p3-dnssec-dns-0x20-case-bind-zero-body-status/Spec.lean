namespace Autoprize

def PDns0x20CaseBind4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDns0x20CaseBind4EffectiveBody 1 cl = 0 ∧ PDns0x20CaseBind4EffectiveBody 0 cl = cl

end Autoprize
