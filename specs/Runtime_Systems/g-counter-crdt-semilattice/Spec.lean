namespace Autoprize

abbrev GCounter (n : Nat) := Fin n -> Nat

def merge {n : Nat} (a b : GCounter n) : GCounter n :=
  fun i => max (a i) (b i)

def inc {n : Nat} (c : GCounter n) (i : Fin n) : GCounter n :=
  fun j => if j = i then c j + 1 else c j

def sumFin : (n : Nat) -> (Fin n -> Nat) -> Nat
  | 0, _ => 0
  | n + 1, f => f ⟨n, Nat.lt_succ_self n⟩ + sumFin n (fun i => f ⟨i.1, Nat.lt_succ_of_lt i.2⟩)

def value {n : Nat} (c : GCounter n) : Nat :=
  sumFin n c

/-- G-Counter Join-Semilattice & Monotonicity Theorem for arbitrary n replicas. -/
def Statement : Prop :=
  ∀ (n : Nat),
    (∀ a b : GCounter n, merge a b = merge b a) ∧
    (∀ a b c : GCounter n, merge (merge a b) c = merge a (merge b c)) ∧
    (∀ a : GCounter n, merge a a = a) ∧
    (∀ a b : GCounter n, value a ≤ value (merge a b)) ∧
    (∀ (a : GCounter n) (i : Fin n), value (inc a i) = value a + 1)

end Autoprize
