namespace Autoprize

def PTls13ExporterEkm1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PTls13ExporterEkm1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13ExporterEkm1Run n (PTls13ExporterEkm1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13ExporterEkm1Run n 6 = 6

end Autoprize
