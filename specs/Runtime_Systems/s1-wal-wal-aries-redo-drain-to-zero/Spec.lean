namespace Autoprize

def PWalAriesRedo6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalAriesRedo6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalAriesRedo6Drain n n = 0

end Autoprize
