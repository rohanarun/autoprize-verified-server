namespace Autoprize

def PQuicKeyPhaseBit8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 32 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 32 →
    1 ≤ PQuicKeyPhaseBit8Aimd cur ok ∧ PQuicKeyPhaseBit8Aimd cur ok ≤ 32

end Autoprize
