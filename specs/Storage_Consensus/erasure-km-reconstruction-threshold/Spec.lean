namespace Autoprize

def survivingCount (n : Nat) (alive : Nat → Bool) : Nat :=
  (List.range n).countP alive

def lostCount (n : Nat) (alive : Nat → Bool) : Nat :=
  (List.range n).countP (fun i => !alive i)

def Statement : Prop :=
  ∀ (k m : Nat) (alive : Nat → Bool),
    lostCount (k + m) alive ≤ m →
    k ≤ survivingCount (k + m) alive

end Autoprize