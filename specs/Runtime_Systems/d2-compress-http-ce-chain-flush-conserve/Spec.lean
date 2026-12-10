namespace Autoprize

structure PD2CompressHttpCeChain9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressHttpCeChain9Flush (c : PD2CompressHttpCeChain9Codec) (k : Nat) : PD2CompressHttpCeChain9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressHttpCeChain9Codec, ∀ k : Nat,
    (PD2CompressHttpCeChain9Flush c k).emitted + (PD2CompressHttpCeChain9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
