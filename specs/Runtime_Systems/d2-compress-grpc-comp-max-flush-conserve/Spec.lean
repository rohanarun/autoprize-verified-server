namespace Autoprize

structure PD2CompressGrpcCompMax9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressGrpcCompMax9Flush (c : PD2CompressGrpcCompMax9Codec) (k : Nat) : PD2CompressGrpcCompMax9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressGrpcCompMax9Codec, ∀ k : Nat,
    (PD2CompressGrpcCompMax9Flush c k).emitted + (PD2CompressGrpcCompMax9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
