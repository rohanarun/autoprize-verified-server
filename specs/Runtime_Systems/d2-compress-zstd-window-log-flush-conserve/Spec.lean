namespace Autoprize

structure PD2CompressZstdWindowLog9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressZstdWindowLog9Flush (c : PD2CompressZstdWindowLog9Codec) (k : Nat) : PD2CompressZstdWindowLog9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressZstdWindowLog9Codec, ∀ k : Nat,
    (PD2CompressZstdWindowLog9Flush c k).emitted + (PD2CompressZstdWindowLog9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
