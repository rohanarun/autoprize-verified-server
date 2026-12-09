namespace Autoprize

def PH3WebtransportSess3Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PH3WebtransportSess3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3WebtransportSess3Run n (PH3WebtransportSess3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 7 → PH3WebtransportSess3Run n s = min (s + n) 7

end Autoprize
