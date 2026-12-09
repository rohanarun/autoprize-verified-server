namespace Autoprize

def PConfigGenMono6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PConfigGenMono6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PConfigGenMono6Drain n n = 0

end Autoprize
