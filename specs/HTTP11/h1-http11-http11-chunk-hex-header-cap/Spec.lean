namespace Autoprize

def PHttp11ChunkHex6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 32 ∧ bytes + hLen ≤ 65536 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PHttp11ChunkHex6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 32 ∧ bytes' ≤ 65536

end Autoprize
