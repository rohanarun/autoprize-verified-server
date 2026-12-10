namespace Autoprize

structure PD2CompressZlibAdler329Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressZlibAdler329Flush (c : PD2CompressZlibAdler329Codec) (k : Nat) : PD2CompressZlibAdler329Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressZlibAdler329Codec, ∀ k : Nat,
    (PD2CompressZlibAdler329Flush c k).emitted + (PD2CompressZlibAdler329Flush c k).buffered = c.emitted + c.buffered

end Autoprize
