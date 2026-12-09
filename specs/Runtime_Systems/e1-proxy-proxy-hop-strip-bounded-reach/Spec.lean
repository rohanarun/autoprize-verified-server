namespace Autoprize

def PProxyHopStrip3Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PProxyHopStrip3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyHopStrip3Run n (PProxyHopStrip3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 10 → PProxyHopStrip3Run n s = min (s + n) 10

end Autoprize
