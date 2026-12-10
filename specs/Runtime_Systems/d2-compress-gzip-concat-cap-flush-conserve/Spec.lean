namespace Autoprize

structure PD2CompressGzipConcatCap9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressGzipConcatCap9Flush (c : PD2CompressGzipConcatCap9Codec) (k : Nat) : PD2CompressGzipConcatCap9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressGzipConcatCap9Codec, ∀ k : Nat,
    (PD2CompressGzipConcatCap9Flush c k).emitted + (PD2CompressGzipConcatCap9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
