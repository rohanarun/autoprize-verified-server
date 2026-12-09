namespace Autoprize

def PX509SelfSignedRoot3Inter (nb1 na1 nb2 na2 : Nat) : Nat × Nat := (max nb1 nb2, min na1 na2)

def Statement : Prop :=
  ∀ nb1 na1 nb2 na2 t : Nat,
    (PX509SelfSignedRoot3Inter nb1 na1 nb2 na2).1 ≤ t → t ≤ (PX509SelfSignedRoot3Inter nb1 na1 nb2 na2).2 →
    (nb1 ≤ t ∧ t ≤ na1) ∧ (nb2 ≤ t ∧ t ≤ na2)

end Autoprize
