namespace Autoprize

def PDnsTcTcpFallback6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 512 ∧ bytes + hLen ≤ 4096 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PDnsTcTcpFallback6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 512 ∧ bytes' ≤ 4096

end Autoprize
