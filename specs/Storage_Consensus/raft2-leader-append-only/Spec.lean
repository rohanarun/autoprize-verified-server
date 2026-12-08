namespace Autoprize

structure Entry where
  term : Nat
  cmd : Nat
  deriving DecidableEq

def IsLogPrefix (p l : List Entry) : Prop :=
  ∃ suffix : List Entry, l = p ++ suffix

inductive LeaderLogStep : List Entry → List Entry → Prop
  | append (l : List Entry) (e : Entry) :
      LeaderLogStep l (l ++ [e])

inductive LeaderLogReach : List Entry → List Entry → Prop
  | refl (l : List Entry) : LeaderLogReach l l
  | step {l1 l2 l3 : List Entry} : LeaderLogReach l1 l2 → LeaderLogStep l2 l3 → LeaderLogReach l1 l3

def Statement : Prop :=
  ∀ l1 l2 : List Entry,
    LeaderLogReach l1 l2 →
    IsLogPrefix l1 l2

end Autoprize