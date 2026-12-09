namespace Autoprize

def PWalReplayConverge6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalReplayConverge6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalReplayConverge6Drain n n = 0

end Autoprize
