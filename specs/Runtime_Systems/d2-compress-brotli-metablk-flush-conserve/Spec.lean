namespace Autoprize

structure PD2CompressBrotliMetablk9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressBrotliMetablk9Flush (c : PD2CompressBrotliMetablk9Codec) (k : Nat) : PD2CompressBrotliMetablk9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressBrotliMetablk9Codec, ∀ k : Nat,
    (PD2CompressBrotliMetablk9Flush c k).emitted + (PD2CompressBrotliMetablk9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
