namespace Autoprize

def PDnssecDsDnskey4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnssecDsDnskey4EffectiveBody 1 cl = 0 ∧ PDnssecDsDnskey4EffectiveBody 0 cl = cl

end Autoprize
