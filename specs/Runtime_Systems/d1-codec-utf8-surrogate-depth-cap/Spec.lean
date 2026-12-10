namespace Autoprize

def PD1CodecUtf8Surrogate0Enter (d : Nat) : Option Nat := if d < 55296 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecUtf8Surrogate0Enter d = some d' → d < d' ∧ d' ≤ 55296

end Autoprize
