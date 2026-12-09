namespace Autoprize

def PDnsEdns0Udp4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnsEdns0Udp4EffectiveBody 1 cl = 0 ∧ PDnsEdns0Udp4EffectiveBody 0 cl = cl

end Autoprize
