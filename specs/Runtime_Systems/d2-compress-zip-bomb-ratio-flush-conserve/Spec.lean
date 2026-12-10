namespace Autoprize

structure PD2CompressZipBombRatio9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressZipBombRatio9Flush (c : PD2CompressZipBombRatio9Codec) (k : Nat) : PD2CompressZipBombRatio9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressZipBombRatio9Codec, ∀ k : Nat,
    (PD2CompressZipBombRatio9Flush c k).emitted + (PD2CompressZipBombRatio9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
