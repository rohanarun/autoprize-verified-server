namespace Autoprize

def PD1CodecProtoFieldNum5StepVarint (bytes : Nat) : Option Nat :=
  if bytes < 10 then some (bytes + 1) else none

def Statement : Prop :=
  ∀ b b' : Nat, PD1CodecProtoFieldNum5StepVarint b = some b' → b' ≤ 10 ∧ b < b'

end Autoprize
