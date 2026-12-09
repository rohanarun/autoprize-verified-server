namespace Autoprize

def PHttp11ClTeConflict6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 64 ∧ bytes + hLen ≤ 8192 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PHttp11ClTeConflict6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 64 ∧ bytes' ≤ 8192

end Autoprize
