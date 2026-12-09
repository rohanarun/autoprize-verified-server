namespace Autoprize

def PWalCompZstdFrame6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalCompZstdFrame6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalCompZstdFrame6Drain n n = 0

end Autoprize
