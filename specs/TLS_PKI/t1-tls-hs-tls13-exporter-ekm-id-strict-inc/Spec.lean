namespace Autoprize

def PTls13ExporterEkm5NextId (id : Nat) : Nat := id + 2

def PTls13ExporterEkm5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PTls13ExporterEkm5AllocN n (PTls13ExporterEkm5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PTls13ExporterEkm5AllocN n id = id + 2 * n ∧ PTls13ExporterEkm5AllocN n id % 2 = id % 2

end Autoprize
