namespace Autoprize

def PDnsBailiwickCheck2Jump (cur target : Nat) : Option Nat :=
  if target < cur then some target else none

def Statement : Prop :=
  ∀ c t1 t2 : Nat, PDnsBailiwickCheck2Jump c t1 = some t1 → PDnsBailiwickCheck2Jump t1 t2 = some t2 → t2 < c

end Autoprize
