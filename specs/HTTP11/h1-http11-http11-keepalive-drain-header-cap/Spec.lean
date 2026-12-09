namespace Autoprize

def PHttp11KeepaliveDrain6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 128 ∧ bytes + hLen ≤ 65536 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PHttp11KeepaliveDrain6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 128 ∧ bytes' ≤ 65536

end Autoprize
