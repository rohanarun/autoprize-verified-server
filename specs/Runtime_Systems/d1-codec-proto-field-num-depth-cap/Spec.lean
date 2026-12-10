namespace Autoprize

def PD1CodecProtoFieldNum0Enter (d : Nat) : Option Nat := if d < 536870911 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecProtoFieldNum0Enter d = some d' → d < d' ∧ d' ≤ 536870911

end Autoprize
