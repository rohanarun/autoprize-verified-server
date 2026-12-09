namespace Autoprize

def PAlertDedupWin6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PAlertDedupWin6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PAlertDedupWin6Drain n n = 0

end Autoprize
