namespace Autoprize

def PD1CodecProtoVarint10b0Enter (d : Nat) : Option Nat := if d < 10 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecProtoVarint10b0Enter d = some d' → d < d' ∧ d' ≤ 10

end Autoprize
