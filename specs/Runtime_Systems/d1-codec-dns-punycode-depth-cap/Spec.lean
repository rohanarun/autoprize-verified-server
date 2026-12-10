namespace Autoprize

def PD1CodecDnsPunycode0Enter (d : Nat) : Option Nat := if d < 63 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecDnsPunycode0Enter d = some d' → d < d' ∧ d' ≤ 63

end Autoprize
