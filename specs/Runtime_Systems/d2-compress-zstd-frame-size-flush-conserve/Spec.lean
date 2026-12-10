namespace Autoprize

structure PD2CompressZstdFrameSize9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressZstdFrameSize9Flush (c : PD2CompressZstdFrameSize9Codec) (k : Nat) : PD2CompressZstdFrameSize9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressZstdFrameSize9Codec, ∀ k : Nat,
    (PD2CompressZstdFrameSize9Flush c k).emitted + (PD2CompressZstdFrameSize9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
