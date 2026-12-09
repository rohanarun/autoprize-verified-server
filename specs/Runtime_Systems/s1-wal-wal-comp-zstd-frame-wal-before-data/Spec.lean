namespace Autoprize

def PWalCompZstdFrame1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PWalCompZstdFrame1CanFlushPage p f1 = true → f1 ≤ f2 →
    PWalCompZstdFrame1CanFlushPage p f2 = true

end Autoprize
