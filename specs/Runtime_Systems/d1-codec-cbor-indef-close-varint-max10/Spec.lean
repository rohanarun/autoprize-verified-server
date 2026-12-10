namespace Autoprize

def PD1CodecCborIndefClose5StepVarint (bytes : Nat) : Option Nat :=
  if bytes < 10 then some (bytes + 1) else none

def Statement : Prop :=
  ∀ b b' : Nat, PD1CodecCborIndefClose5StepVarint b = some b' → b' ≤ 10 ∧ b < b'

end Autoprize
