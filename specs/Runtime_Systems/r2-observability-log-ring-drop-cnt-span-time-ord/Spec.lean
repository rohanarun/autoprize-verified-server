namespace Autoprize

def PLogRingDropCnt8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PLogRingDropCnt8Finish s e ∧ PLogRingDropCnt8Finish s e - s + s = PLogRingDropCnt8Finish s e

end Autoprize
