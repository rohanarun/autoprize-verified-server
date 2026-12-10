namespace Autoprize

structure PD2CompressBrotliWinBits9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressBrotliWinBits9Flush (c : PD2CompressBrotliWinBits9Codec) (k : Nat) : PD2CompressBrotliWinBits9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressBrotliWinBits9Codec, ∀ k : Nat,
    (PD2CompressBrotliWinBits9Flush c k).emitted + (PD2CompressBrotliWinBits9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
