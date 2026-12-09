namespace Autoprize

def PHttp11HostAuthority6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 64 ∧ bytes + hLen ≤ 255 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PHttp11HostAuthority6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 64 ∧ bytes' ≤ 255

end Autoprize
