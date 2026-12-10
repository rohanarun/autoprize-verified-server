namespace Autoprize

structure PD2CompressDeflateLz77Dist9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressDeflateLz77Dist9Flush (c : PD2CompressDeflateLz77Dist9Codec) (k : Nat) : PD2CompressDeflateLz77Dist9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressDeflateLz77Dist9Codec, ∀ k : Nat,
    (PD2CompressDeflateLz77Dist9Flush c k).emitted + (PD2CompressDeflateLz77Dist9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
