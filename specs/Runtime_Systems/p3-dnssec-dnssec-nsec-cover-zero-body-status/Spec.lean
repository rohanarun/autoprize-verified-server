namespace Autoprize

def PDnssecNsecCover4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnssecNsecCover4EffectiveBody 1 cl = 0 ∧ PDnssecNsecCover4EffectiveBody 0 cl = cl

end Autoprize
