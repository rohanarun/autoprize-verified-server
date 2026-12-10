namespace Autoprize

def PD1CodecSqlParamBind0Enter (d : Nat) : Option Nat := if d < 128 then some (d + 1) else none

def Statement : Prop :=
  ∀ d d' : Nat, PD1CodecSqlParamBind0Enter d = some d' → d < d' ∧ d' ≤ 128

end Autoprize
