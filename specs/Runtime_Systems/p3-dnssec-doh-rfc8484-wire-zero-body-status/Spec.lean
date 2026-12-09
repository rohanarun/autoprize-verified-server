namespace Autoprize

def PDohRfc8484Wire4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDohRfc8484Wire4EffectiveBody 1 cl = 0 ∧ PDohRfc8484Wire4EffectiveBody 0 cl = cl

end Autoprize
