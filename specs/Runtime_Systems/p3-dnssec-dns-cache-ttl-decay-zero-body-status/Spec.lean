namespace Autoprize

def PDnsCacheTtlDecay4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnsCacheTtlDecay4EffectiveBody 1 cl = 0 ∧ PDnsCacheTtlDecay4EffectiveBody 0 cl = cl

end Autoprize
