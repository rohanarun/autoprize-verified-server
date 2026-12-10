namespace Autoprize

def PD1CodecTlvLengthExact0Enter (d : Nat) : Option Nat := if d < 65536 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecTlvLengthExact0Enter d = some d' → d < d' ∧ d' ≤ 65536

end Autoprize
