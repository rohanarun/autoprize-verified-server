namespace Autoprize

structure PD2CompressDeflateBlkFinal9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressDeflateBlkFinal9Flush (c : PD2CompressDeflateBlkFinal9Codec) (k : Nat) : PD2CompressDeflateBlkFinal9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressDeflateBlkFinal9Codec, ∀ k : Nat,
    (PD2CompressDeflateBlkFinal9Flush c k).emitted + (PD2CompressDeflateBlkFinal9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
