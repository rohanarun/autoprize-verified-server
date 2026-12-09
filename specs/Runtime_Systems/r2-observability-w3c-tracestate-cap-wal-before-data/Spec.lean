namespace Autoprize

def PW3cTracestateCap1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PW3cTracestateCap1CanFlushPage p f1 = true → f1 ≤ f2 →
    PW3cTracestateCap1CanFlushPage p f2 = true

end Autoprize
