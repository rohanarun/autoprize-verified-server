namespace Autoprize

structure PD2CompressSnappyVarint9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressSnappyVarint9Flush (c : PD2CompressSnappyVarint9Codec) (k : Nat) : PD2CompressSnappyVarint9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressSnappyVarint9Codec, ∀ k : Nat,
    (PD2CompressSnappyVarint9Flush c k).emitted + (PD2CompressSnappyVarint9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
