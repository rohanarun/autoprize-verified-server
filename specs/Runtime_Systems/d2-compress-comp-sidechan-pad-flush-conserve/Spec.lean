namespace Autoprize

structure PD2CompressCompSidechanPad9Codec where
  emitted : Nat
  buffered : Nat

def PD2CompressCompSidechanPad9Flush (c : PD2CompressCompSidechanPad9Codec) (k : Nat) : PD2CompressCompSidechanPad9Codec :=
  let n := min c.buffered k
  { emitted := c.emitted + n, buffered := c.buffered - n }

def Statement : Prop :=
  ∀ c : PD2CompressCompSidechanPad9Codec, ∀ k : Nat,
    (PD2CompressCompSidechanPad9Flush c k).emitted + (PD2CompressCompSidechanPad9Flush c k).buffered = c.emitted + c.buffered

end Autoprize
