namespace Autoprize

def PD1CodecFlatbufVtable0Enter (d : Nat) : Option Nat := if d < 4096 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecFlatbufVtable0Enter d = some d' → d < d' ∧ d' ≤ 4096

end Autoprize
