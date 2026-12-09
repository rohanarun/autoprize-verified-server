namespace Autoprize

def PDnsEdns0Udp6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 1232 ∧ bytes + hLen ≤ 4096 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PDnsEdns0Udp6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 1232 ∧ bytes' ≤ 4096

end Autoprize
