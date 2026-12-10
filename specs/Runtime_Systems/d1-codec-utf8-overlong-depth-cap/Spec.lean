namespace Autoprize

def PD1CodecUtf8Overlong0Enter (d : Nat) : Option Nat := if d < 4 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecUtf8Overlong0Enter d = some d' → d < d' ∧ d' ≤ 4

end Autoprize
