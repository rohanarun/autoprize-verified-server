namespace Autoprize

def PD1CodecUrlPctNorm0Enter (d : Nat) : Option Nat := if d < 2048 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecUrlPctNorm0Enter d = some d' → d < d' ∧ d' ≤ 2048

end Autoprize
