namespace Autoprize

def PDaneTlsa3112Jump (cur target : Nat) : Option Nat :=
  if target < cur then some target else none

def Statement : Prop :=
  ∀ c t1 t2 : Nat, PDaneTlsa3112Jump c t1 = some t1 → PDaneTlsa3112Jump t1 t2 = some t2 → t2 < c

end Autoprize
