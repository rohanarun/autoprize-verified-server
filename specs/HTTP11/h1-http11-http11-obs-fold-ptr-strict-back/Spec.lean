namespace Autoprize

def PHttp11ObsFold2Jump (cur target : Nat) : Option Nat :=
  if target < cur then some target else none

def Statement : Prop :=
  ∀ c t1 t2 : Nat, PHttp11ObsFold2Jump c t1 = some t1 → PHttp11ObsFold2Jump t1 t2 = some t2 → t2 < c

end Autoprize
