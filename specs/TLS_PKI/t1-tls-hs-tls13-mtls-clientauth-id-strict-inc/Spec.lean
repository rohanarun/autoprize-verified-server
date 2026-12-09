namespace Autoprize

def PTls13MtlsClientauth5NextId (id : Nat) : Nat := id + 2

def PTls13MtlsClientauth5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PTls13MtlsClientauth5AllocN n (PTls13MtlsClientauth5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PTls13MtlsClientauth5AllocN n id = id + 2 * n ∧ PTls13MtlsClientauth5AllocN n id % 2 = id % 2

end Autoprize
