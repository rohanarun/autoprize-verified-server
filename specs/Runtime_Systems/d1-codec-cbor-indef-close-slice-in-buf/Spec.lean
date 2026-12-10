namespace Autoprize

def PD1CodecCborIndefClose1ReadField (off flen bufLen : Nat) : Option Nat :=
  if off + flen ≤ bufLen then some (off + flen) else none

def Statement : Prop :=
  ∀ o f b n : Nat, PD1CodecCborIndefClose1ReadField o f b = some n → o ≤ n ∧ n ≤ b

end Autoprize
