namespace Autoprize

structure PD2CompressDeflateHuffKraft9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressDeflateHuffKraft9Flush (c : PD2CompressDeflateHuffKraft9Codec) (k : Nat) : PD2CompressDeflateHuffKraft9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressDeflateHuffKraft9Codec, ∀ k : Nat,
    (PD2CompressDeflateHuffKraft9Flush c k).emitted + (PD2CompressDeflateHuffKraft9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
