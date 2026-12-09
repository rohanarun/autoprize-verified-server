namespace Autoprize

def PWalFsyncBarrier1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PWalFsyncBarrier1CanFlushPage p f1 = true → f1 ≤ f2 →
    PWalFsyncBarrier1CanFlushPage p f2 = true

end Autoprize
