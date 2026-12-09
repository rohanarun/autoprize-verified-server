namespace Autoprize

def PTls13MtlsClientauth3Step (st : Nat) : Nat := if st < 9 then st + 1 else 9

def PTls13MtlsClientauth3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13MtlsClientauth3Run n (PTls13MtlsClientauth3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 9 → PTls13MtlsClientauth3Run n s = min (s + n) 9

end Autoprize
