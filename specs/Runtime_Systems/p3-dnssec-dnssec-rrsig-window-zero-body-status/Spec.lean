namespace Autoprize

def PDnssecRrsigWindow4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnssecRrsigWindow4EffectiveBody 1 cl = 0 ∧ PDnssecRrsigWindow4EffectiveBody 0 cl = cl

end Autoprize
