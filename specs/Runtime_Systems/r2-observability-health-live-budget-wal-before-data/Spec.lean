namespace Autoprize

def PHealthLiveBudget1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PHealthLiveBudget1CanFlushPage p f1 = true → f1 ≤ f2 →
    PHealthLiveBudget1CanFlushPage p f2 = true

end Autoprize
