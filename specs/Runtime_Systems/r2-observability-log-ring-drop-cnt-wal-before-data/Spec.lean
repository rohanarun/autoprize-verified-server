namespace Autoprize

def PLogRingDropCnt1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PLogRingDropCnt1CanFlushPage p f1 = true → f1 ≤ f2 →
    PLogRingDropCnt1CanFlushPage p f2 = true

end Autoprize
