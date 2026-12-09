namespace Autoprize

def PCuckooEvictBound3Split (n : Nat) : Nat × Nat := (n / 2, n - n / 2)

def Statement : Prop :=
  ∀ m : Nat, 0 < m →
    let p := PCuckooEvictBound3Split (2 * m)
    p.1 = m ∧ p.2 = m ∧ p.1 + p.2 = 2 * m

end Autoprize
