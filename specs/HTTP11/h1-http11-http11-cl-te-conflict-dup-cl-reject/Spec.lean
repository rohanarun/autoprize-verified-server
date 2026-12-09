namespace Autoprize

def PHttp11ClTeConflict5MergeCL (cl1 cl2 : Nat) : Option Nat :=
  if cl1 = cl2 then some cl1 else none

def Statement : Prop :=
  ∀ a b v : Nat, PHttp11ClTeConflict5MergeCL a b = some v → a = b ∧ v = a

end Autoprize
