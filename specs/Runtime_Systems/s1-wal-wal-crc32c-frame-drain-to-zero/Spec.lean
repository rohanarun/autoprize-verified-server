namespace Autoprize

def PWalCrc32cFrame6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalCrc32cFrame6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalCrc32cFrame6Drain n n = 0

end Autoprize
