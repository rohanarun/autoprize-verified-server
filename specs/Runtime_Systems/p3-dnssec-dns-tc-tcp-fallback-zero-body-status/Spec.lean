namespace Autoprize

def PDnsTcTcpFallback4EffectiveBody (isNoBody cl : Nat) : Nat :=
  if isNoBody = 1 then 0 else cl

def Statement : Prop :=
  ∀ cl : Nat, PDnsTcTcpFallback4EffectiveBody 1 cl = 0 ∧ PDnsTcTcpFallback4EffectiveBody 0 cl = cl

end Autoprize
