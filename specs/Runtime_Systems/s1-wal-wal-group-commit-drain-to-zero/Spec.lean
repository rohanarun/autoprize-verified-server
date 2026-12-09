namespace Autoprize

def PWalGroupCommit6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalGroupCommit6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalGroupCommit6Drain n n = 0

end Autoprize
