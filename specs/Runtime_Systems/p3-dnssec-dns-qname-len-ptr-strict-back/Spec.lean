namespace Autoprize

def PDnsQnameLen2Jump (cur target : Nat) : Option Nat :=
  if target < cur then some target else none

def Statement : Prop :=
  ∀ c t1 t2 : Nat, PDnsQnameLen2Jump c t1 = some t1 → PDnsQnameLen2Jump t1 t2 = some t2 → t2 < c

end Autoprize
