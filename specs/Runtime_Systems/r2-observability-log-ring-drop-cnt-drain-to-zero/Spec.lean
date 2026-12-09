namespace Autoprize

def PLogRingDropCnt6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PLogRingDropCnt6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PLogRingDropCnt6Drain n n = 0

end Autoprize
