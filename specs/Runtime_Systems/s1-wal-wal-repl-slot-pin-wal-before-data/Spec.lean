namespace Autoprize

def PWalReplSlotPin1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PWalReplSlotPin1CanFlushPage p f1 = true → f1 ≤ f2 →
    PWalReplSlotPin1CanFlushPage p f2 = true

end Autoprize
