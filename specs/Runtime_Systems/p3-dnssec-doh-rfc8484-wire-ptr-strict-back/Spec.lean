namespace Autoprize

def PDohRfc8484Wire2Jump (cur target : Nat) : Option Nat :=
  if target < cur then some target else none

def Statement : Prop :=
  ∀ c t1 t2 : Nat, PDohRfc8484Wire2Jump c t1 = some t1 → PDohRfc8484Wire2Jump t1 t2 = some t2 → t2 < c

end Autoprize
