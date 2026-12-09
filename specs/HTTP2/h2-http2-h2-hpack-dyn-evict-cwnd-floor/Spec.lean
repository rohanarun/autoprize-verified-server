namespace Autoprize

def PH2HpackDynEvict6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 32

def Statement : Prop :=
  ∀ cwnd : Nat, 32 ≤ PH2HpackDynEvict6OnLoss cwnd

end Autoprize
