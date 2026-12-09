namespace Autoprize

def PDnssecNsec3Iter2Jump (cur target : Nat) : Option Nat :=
  if target < cur then some target else none

def Statement : Prop :=
  ∀ c t1 t2 : Nat, PDnssecNsec3Iter2Jump c t1 = some t1 → PDnssecNsec3Iter2Jump t1 t2 = some t2 → t2 < c

end Autoprize
