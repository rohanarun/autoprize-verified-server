namespace Autoprize

def PWalBeforeData6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalBeforeData6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalBeforeData6Drain n n = 0

end Autoprize
