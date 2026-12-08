namespace Autoprize

def allDistinctNat : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ allDistinctNat xs

def qualifies (t : Nat) (xs : List Nat) : Prop :=
  allDistinctNat xs ∧ t ≤ xs.length

def Statement : Prop :=
  ∀ (t x : Nat) (xs : List Nat),
    1 ≤ t →
    (qualifies t (x :: xs) → (x :: xs).length = t → ¬ qualifies t xs) ∧
    (qualifies t xs → x ∉ xs → qualifies t (x :: xs))

end Autoprize