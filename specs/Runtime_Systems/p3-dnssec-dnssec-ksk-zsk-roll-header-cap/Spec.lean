namespace Autoprize

def PDnssecKskZskRoll6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 32 ∧ bytes + hLen ≤ 128 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PDnssecKskZskRoll6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 32 ∧ bytes' ≤ 128

end Autoprize
