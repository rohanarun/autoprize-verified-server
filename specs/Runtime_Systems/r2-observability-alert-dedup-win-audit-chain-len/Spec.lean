namespace Autoprize

def PAlertDedupWin9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PAlertDedupWin9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PAlertDedupWin9AppendN k len = len + k

end Autoprize
