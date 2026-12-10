namespace Autoprize

structure PD2CompressZstdFseTable9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressZstdFseTable9Flush (c : PD2CompressZstdFseTable9Codec) (k : Nat) : PD2CompressZstdFseTable9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressZstdFseTable9Codec, ∀ k : Nat,
    (PD2CompressZstdFseTable9Flush c k).emitted + (PD2CompressZstdFseTable9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
