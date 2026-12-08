namespace Autoprize

def framePair (a b : List Nat) : List Nat :=
  (a.length :: a) ++ (b.length :: b)

def Statement : Prop :=
  ∀ a1 b1 a2 b2 : List Nat,
    framePair a1 b1 = framePair a2 b2 →
    a1 = a2 ∧ b1 = b2

end Autoprize