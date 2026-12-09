namespace Autoprize

def PDnssecNsec3Iter6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 50 ∧ bytes + hLen ≤ 150 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PDnssecNsec3Iter6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 50 ∧ bytes' ≤ 150

end Autoprize
