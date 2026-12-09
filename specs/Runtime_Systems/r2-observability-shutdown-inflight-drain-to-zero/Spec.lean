namespace Autoprize

def PShutdownInflight6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PShutdownInflight6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PShutdownInflight6Drain n n = 0

end Autoprize
