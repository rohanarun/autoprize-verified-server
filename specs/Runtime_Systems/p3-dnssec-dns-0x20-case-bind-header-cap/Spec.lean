namespace Autoprize

def PDns0x20CaseBind6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 63 ∧ bytes + hLen ≤ 255 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PDns0x20CaseBind6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 63 ∧ bytes' ≤ 255

end Autoprize
