namespace Autoprize

structure RaftEntry where
  term : Nat
  cmd : Nat
  deriving DecidableEq

def LogMatchingStep (l1 l2 : List RaftEntry) : Prop :=
  ∀ i (h1 : i < l1.length) (h2 : i < l2.length),
    (l1[i]'h1).term = (l2[i]'h2).term →
    l1[i]'h1 = l2[i]'h2 ∧
    (∀ j (hj : j + 1 = i),
      (l1[j]'(Nat.lt_trans (Nat.lt_of_lt_of_eq (Nat.lt_succ_self j) hj) h1)).term =
      (l2[j]'(Nat.lt_trans (Nat.lt_of_lt_of_eq (Nat.lt_succ_self j) hj) h2)).term)

def Statement : Prop :=
  ∀ (l1 l2 : List RaftEntry) (k : Nat) (hk1 : k < l1.length) (hk2 : k < l2.length),
    LogMatchingStep l1 l2 →
    (l1[k]'hk1).term = (l2[k]'hk2).term →
    ∀ j (hjk : j ≤ k),
      l1[j]'(Nat.lt_of_le_of_lt hjk hk1) = l2[j]'(Nat.lt_of_le_of_lt hjk hk2)

end Autoprize