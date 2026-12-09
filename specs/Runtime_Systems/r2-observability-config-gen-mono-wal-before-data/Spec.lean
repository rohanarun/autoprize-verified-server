namespace Autoprize

def PConfigGenMono1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PConfigGenMono1CanFlushPage p f1 = true → f1 ≤ f2 →
    PConfigGenMono1CanFlushPage p f2 = true

end Autoprize
