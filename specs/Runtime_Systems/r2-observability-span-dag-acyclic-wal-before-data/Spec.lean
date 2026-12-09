namespace Autoprize

def PSpanDagAcyclic1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PSpanDagAcyclic1CanFlushPage p f1 = true → f1 ≤ f2 →
    PSpanDagAcyclic1CanFlushPage p f2 = true

end Autoprize
