namespace Autoprize

structure PD2CompressLz4BlockBounds9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressLz4BlockBounds9Flush (c : PD2CompressLz4BlockBounds9Codec) (k : Nat) : PD2CompressLz4BlockBounds9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressLz4BlockBounds9Codec, ∀ k : Nat,
    (PD2CompressLz4BlockBounds9Flush c k).emitted + (PD2CompressLz4BlockBounds9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
