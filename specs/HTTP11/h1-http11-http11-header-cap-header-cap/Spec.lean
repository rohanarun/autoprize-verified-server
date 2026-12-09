namespace Autoprize

def PHttp11HeaderCap6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 100 ∧ bytes + hLen ≤ 8192 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PHttp11HeaderCap6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 100 ∧ bytes' ≤ 8192

end Autoprize
