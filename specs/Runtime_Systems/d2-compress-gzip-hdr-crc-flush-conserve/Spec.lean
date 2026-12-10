namespace Autoprize

structure PD2CompressGzipHdrCrc9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressGzipHdrCrc9Flush (c : PD2CompressGzipHdrCrc9Codec) (k : Nat) : PD2CompressGzipHdrCrc9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressGzipHdrCrc9Codec, ∀ k : Nat,
    (PD2CompressGzipHdrCrc9Flush c k).emitted + (PD2CompressGzipHdrCrc9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
