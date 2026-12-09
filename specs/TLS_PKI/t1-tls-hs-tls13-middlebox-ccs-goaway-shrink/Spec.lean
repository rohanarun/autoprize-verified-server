namespace Autoprize

def PTls13MiddleboxCcs7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13MiddleboxCcs7UpdateGoaway (PTls13MiddleboxCcs7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13MiddleboxCcs7UpdateGoaway (PTls13MiddleboxCcs7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13MiddleboxCcs7UpdateGoaway (PTls13MiddleboxCcs7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
