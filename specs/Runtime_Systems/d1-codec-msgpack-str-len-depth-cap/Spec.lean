namespace Autoprize

def PD1CodecMsgpackStrLen0Enter (d : Nat) : Option Nat := if d < 65536 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecMsgpackStrLen0Enter d = some d' → d < d' ∧ d' ≤ 65536

end Autoprize
