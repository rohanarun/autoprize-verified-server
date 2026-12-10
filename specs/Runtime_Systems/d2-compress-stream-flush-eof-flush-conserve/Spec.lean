namespace Autoprize

structure PD2CompressStreamFlushEof9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressStreamFlushEof9Flush (c : PD2CompressStreamFlushEof9Codec) (k : Nat) : PD2CompressStreamFlushEof9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressStreamFlushEof9Codec, ∀ k : Nat,
    (PD2CompressStreamFlushEof9Flush c k).emitted + (PD2CompressStreamFlushEof9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
