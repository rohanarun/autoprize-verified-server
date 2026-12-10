namespace Autoprize

def PD1CodecGraphqlDepth0Enter (d : Nat) : Option Nat := if d < 16 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecGraphqlDepth0Enter d = some d' → d < d' ∧ d' ≤ 16

end Autoprize
