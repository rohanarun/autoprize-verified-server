namespace Autoprize

def totalMem : List Nat → Nat
  | [] => 0
  | k :: rest => 2 ^ k + totalMem rest

inductive BuddyStep : List Nat → List Nat → Prop
  | splitBlock (pre post : List Nat) (k : Nat) :
      BuddyStep (pre ++ (k + 1) :: post) (pre ++ k :: k :: post)
  | coalescePair (pre post : List Nat) (k : Nat) :
      BuddyStep (pre ++ k :: k :: post) (pre ++ (k + 1) :: post)

inductive BuddyReach : List Nat → List Nat → Prop
  | refl (bs : List Nat) : BuddyReach bs bs
  | step {b1 b2 b3 : List Nat} : BuddyReach b1 b2 → BuddyStep b2 b3 → BuddyReach b1 b3

def Statement : Prop :=
  ∀ b0 b : List Nat,
    BuddyReach b0 b →
    totalMem b = totalMem b0

end Autoprize