namespace Autoprize

def PLogRingDropCnt9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PLogRingDropCnt9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PLogRingDropCnt9AppendN k len = len + k

end Autoprize
