namespace Autoprize

def PPromCounterMono6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PPromCounterMono6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PPromCounterMono6Drain n n = 0

end Autoprize
