namespace Autoprize

def PShutdownDeadline6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PShutdownDeadline6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PShutdownDeadline6Drain n n = 0

end Autoprize
