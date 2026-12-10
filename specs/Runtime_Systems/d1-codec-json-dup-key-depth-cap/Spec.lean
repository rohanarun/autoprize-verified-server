namespace Autoprize

def PD1CodecJsonDupKey0Enter (d : Nat) : Option Nat := if d < 128 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecJsonDupKey0Enter d = some d' → d < d' ∧ d' ≤ 128

end Autoprize
