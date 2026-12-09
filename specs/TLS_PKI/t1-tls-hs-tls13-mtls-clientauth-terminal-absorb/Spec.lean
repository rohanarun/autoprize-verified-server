namespace Autoprize

def PTls13MtlsClientauth1Step (st : Nat) : Nat := if st < 9 then st + 1 else 9

def PTls13MtlsClientauth1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13MtlsClientauth1Run n (PTls13MtlsClientauth1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13MtlsClientauth1Run n 9 = 9

end Autoprize
