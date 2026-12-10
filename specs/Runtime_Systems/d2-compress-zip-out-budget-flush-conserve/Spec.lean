namespace Autoprize

structure PD2CompressZipOutBudget9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressZipOutBudget9Flush (c : PD2CompressZipOutBudget9Codec) (k : Nat) : PD2CompressZipOutBudget9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressZipOutBudget9Codec, ∀ k : Nat,
    (PD2CompressZipOutBudget9Flush c k).emitted + (PD2CompressZipOutBudget9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
