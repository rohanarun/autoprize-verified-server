namespace Autoprize

def PDaneTlsa3116AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 32 ∧ bytes + hLen ≤ 64 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PDaneTlsa3116AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 32 ∧ bytes' ≤ 64

end Autoprize
