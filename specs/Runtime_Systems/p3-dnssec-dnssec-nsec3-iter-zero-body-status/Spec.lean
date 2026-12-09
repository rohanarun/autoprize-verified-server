namespace Autoprize

def PDnssecNsec3Iter4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnssecNsec3Iter4EffectiveBody 1 cl = 0 ∧ PDnssecNsec3Iter4EffectiveBody 0 cl = cl

end Autoprize
