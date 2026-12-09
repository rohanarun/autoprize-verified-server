namespace Autoprize

def PDnsQnameLen6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 255 ∧ bytes + hLen ≤ 512 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PDnsQnameLen6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 255 ∧ bytes' ≤ 512

end Autoprize
