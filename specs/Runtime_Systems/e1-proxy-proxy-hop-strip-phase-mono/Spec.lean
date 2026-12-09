namespace Autoprize

def PProxyHopStrip0Step (st : Nat) : Nat := if st < 10 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyHopStrip0Step st ∧ (st ≤ 10 → PProxyHopStrip0Step st ≤ 10)

end Autoprize
