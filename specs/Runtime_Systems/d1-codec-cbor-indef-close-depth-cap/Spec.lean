namespace Autoprize

def PD1CodecCborIndefClose0Enter (d : Nat) : Option Nat := if d < 64 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecCborIndefClose0Enter d = some d' → d < d' ∧ d' ≤ 64

end Autoprize
