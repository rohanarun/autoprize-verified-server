namespace Autoprize

def PWalLsnMono6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalLsnMono6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalLsnMono6Drain n n = 0

end Autoprize
