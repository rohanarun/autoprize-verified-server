namespace Autoprize

def PWalNvmeAtomic6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalNvmeAtomic6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalNvmeAtomic6Drain n n = 0

end Autoprize
