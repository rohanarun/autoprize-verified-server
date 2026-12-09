namespace Autoprize

def PTls13EchInner7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13EchInner7UpdateGoaway (PTls13EchInner7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13EchInner7UpdateGoaway (PTls13EchInner7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13EchInner7UpdateGoaway (PTls13EchInner7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
