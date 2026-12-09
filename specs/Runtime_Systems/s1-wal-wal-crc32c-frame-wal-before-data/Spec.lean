namespace Autoprize

def PWalCrc32cFrame1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PWalCrc32cFrame1CanFlushPage p f1 = true → f1 ≤ f2 →
    PWalCrc32cFrame1CanFlushPage p f2 = true

end Autoprize
