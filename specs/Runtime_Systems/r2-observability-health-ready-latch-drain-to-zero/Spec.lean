namespace Autoprize

def PHealthReadyLatch6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PHealthReadyLatch6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PHealthReadyLatch6Drain n n = 0

end Autoprize
