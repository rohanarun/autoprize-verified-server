namespace Autoprize

def PWal2pcPrepare1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PWal2pcPrepare1CanFlushPage p f1 = true → f1 ≤ f2 →
    PWal2pcPrepare1CanFlushPage p f2 = true

end Autoprize
