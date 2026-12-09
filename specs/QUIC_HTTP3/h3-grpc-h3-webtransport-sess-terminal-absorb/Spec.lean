namespace Autoprize

def PH3WebtransportSess1Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PH3WebtransportSess1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3WebtransportSess1Run n (PH3WebtransportSess1Step s)

def Statement : Prop :=
  ∀ n : Nat, PH3WebtransportSess1Run n 7 = 7

end Autoprize
