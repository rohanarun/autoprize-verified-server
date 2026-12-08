namespace Autoprize

def childDeadline (parentDeadline localCap : Nat) : Nat :=
  min parentDeadline localCap

def propagate (rootDeadline : Nat) : List Nat -> Nat
  | [] => rootDeadline
  | cap :: rest => propagate (childDeadline rootDeadline cap) rest

def Statement : Prop :=
  ∀ (root : Nat) (caps : List Nat),
    propagate root caps ≤ root ∧
    ∀ c ∈ caps, propagate root caps ≤ c

end Autoprize
