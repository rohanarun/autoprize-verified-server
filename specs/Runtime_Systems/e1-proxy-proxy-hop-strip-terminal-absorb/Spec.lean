namespace Autoprize

def PProxyHopStrip1Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PProxyHopStrip1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyHopStrip1Run n (PProxyHopStrip1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyHopStrip1Run n 10 = 10

end Autoprize
