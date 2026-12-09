namespace Autoprize

def PDnsCacheTtlDecay6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 300 ∧ bytes + hLen ≤ 86400 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PDnsCacheTtlDecay6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 300 ∧ bytes' ≤ 86400

end Autoprize
