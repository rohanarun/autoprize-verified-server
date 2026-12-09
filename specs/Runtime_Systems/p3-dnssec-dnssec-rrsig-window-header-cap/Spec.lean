namespace Autoprize

def PDnssecRrsigWindow6AddHeader (cnt bytes hLen : Nat) : Option (Nat × Nat) :=
  if cnt + 1 ≤ 3600 ∧ bytes + hLen ≤ 86400 then some (cnt + 1, bytes + hLen) else none

def Statement : Prop :=
  ∀ cnt bytes hLen cnt' bytes',
    PDnssecRrsigWindow6AddHeader cnt bytes hLen = some (cnt', bytes') →
    cnt' ≤ 3600 ∧ bytes' ≤ 86400

end Autoprize
