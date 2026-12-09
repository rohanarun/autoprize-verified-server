namespace Autoprize

def PDnssecAdBit4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnssecAdBit4EffectiveBody 1 cl = 0 ∧ PDnssecAdBit4EffectiveBody 0 cl = cl

end Autoprize
