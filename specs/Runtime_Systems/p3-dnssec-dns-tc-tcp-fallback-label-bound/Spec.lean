namespace Autoprize

def PDnsTcTcpFallback1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 512 ∧ used + fieldLen ≤ 4096 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PDnsTcTcpFallback1ParseField f u = some u' → f ≤ 512 ∧ u' ≤ 4096 ∧ u ≤ u'

end Autoprize
