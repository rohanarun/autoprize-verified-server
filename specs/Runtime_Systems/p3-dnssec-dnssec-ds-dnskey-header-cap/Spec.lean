namespace Autoprize

def PDnssecDsDnskey6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 32 ∧ bytes + hLen ≤ 256 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PDnssecDsDnskey6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 32 ∧ bytes' ≤ 256

end Autoprize
