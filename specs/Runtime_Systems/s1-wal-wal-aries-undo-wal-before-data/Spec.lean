namespace Autoprize

def PWalAriesUndo1CanFlushPage (pageLsn flushedLsn : Nat) : Bool :=
  decide (pageLsn ≤ flushedLsn)

def Statement : Prop :=
  ∀ p f1 f2 : Nat, PWalAriesUndo1CanFlushPage p f1 = true → f1 ≤ f2 →
    PWalAriesUndo1CanFlushPage p f2 = true

end Autoprize
