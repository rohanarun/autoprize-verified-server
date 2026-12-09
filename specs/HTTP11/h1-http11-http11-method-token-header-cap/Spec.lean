namespace Autoprize

def PHttp11MethodToken6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 16 ∧ bytes + hLen ≤ 64 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PHttp11MethodToken6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 16 ∧ bytes' ≤ 64

end Autoprize
