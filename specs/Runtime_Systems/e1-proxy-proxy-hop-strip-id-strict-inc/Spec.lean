namespace Autoprize

def PProxyHopStrip5NextId (id : Nat) : Nat := id + 2

def PProxyHopStrip5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyHopStrip5AllocN n (PProxyHopStrip5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyHopStrip5AllocN n id = id + 2 * n ∧ PProxyHopStrip5AllocN n id % 2 = id % 2

end Autoprize
