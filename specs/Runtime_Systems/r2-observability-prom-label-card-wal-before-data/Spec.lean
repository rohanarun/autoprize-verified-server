namespace Autoprize

def PPromLabelCard1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PPromLabelCard1CanFlushPage p f1 = true → f1 ≤ f2 →
    PPromLabelCard1CanFlushPage p f2 = true

end Autoprize
