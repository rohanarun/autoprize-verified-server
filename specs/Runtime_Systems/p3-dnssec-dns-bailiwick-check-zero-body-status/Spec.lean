namespace Autoprize

def PDnsBailiwickCheck4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnsBailiwickCheck4EffectiveBody 1 cl = 0 ∧ PDnsBailiwickCheck4EffectiveBody 0 cl = cl

end Autoprize
