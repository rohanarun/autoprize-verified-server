namespace Autoprize

def PDnssecAdBit2Jump (cur target : Nat) : Option Nat :=
  if target < cur then some target else none

def Statement : Prop :=
  ∀ c t1 t2 : Nat, PDnssecAdBit2Jump c t1 = some t1 → PDnssecAdBit2Jump t1 t2 = some t2 → t2 < c

end Autoprize
