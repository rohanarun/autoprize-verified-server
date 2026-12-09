namespace Autoprize

def PTls13HrrCookie7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13HrrCookie7UpdateGoaway (PTls13HrrCookie7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13HrrCookie7UpdateGoaway (PTls13HrrCookie7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13HrrCookie7UpdateGoaway (PTls13HrrCookie7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
