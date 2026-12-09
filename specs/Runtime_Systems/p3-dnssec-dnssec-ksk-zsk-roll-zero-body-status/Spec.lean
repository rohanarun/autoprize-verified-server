namespace Autoprize

def PDnssecKskZskRoll4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnssecKskZskRoll4EffectiveBody 1 cl = 0 ∧ PDnssecKskZskRoll4EffectiveBody 0 cl = cl

end Autoprize
