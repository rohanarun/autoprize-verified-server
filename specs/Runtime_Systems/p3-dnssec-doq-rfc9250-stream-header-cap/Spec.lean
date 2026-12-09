namespace Autoprize

def PDoqRfc9250Stream6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 512 ∧ bytes + hLen ≤ 65535 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PDoqRfc9250Stream6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 512 ∧ bytes' ≤ 65535

end Autoprize
