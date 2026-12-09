namespace Autoprize

def PWalTruncateSafe6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalTruncateSafe6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalTruncateSafe6Drain n n = 0

end Autoprize
