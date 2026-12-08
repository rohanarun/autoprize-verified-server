namespace Autoprize

def RankEdge (rank : Nat → Nat) (l1 l2 : Nat) : Prop :=
  rank l1 < rank l2

inductive LockWaitPath (rank : Nat → Nat) : Nat → Nat → Prop
  | edge {a b : Nat} : RankEdge rank a b → LockWaitPath rank a b
  | trans {a b c : Nat} : RankEdge rank a b → LockWaitPath rank b c → LockWaitPath rank a c

def Statement : Prop :=
  ∀ (rank : Nat → Nat) (l : Nat),
    ¬ LockWaitPath rank l l

end Autoprize