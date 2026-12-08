namespace Autoprize

def maxOver (f : Nat → Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => Nat.max (f x) (maxOver f xs)

def Statement : Prop :=
  ∀ (qPrep : List Nat) (maxAcc : Nat → Nat) (b a : Nat),
    a ∈ qPrep →
    b ≤ maxAcc a →
    b ≤ maxOver maxAcc qPrep

end Autoprize