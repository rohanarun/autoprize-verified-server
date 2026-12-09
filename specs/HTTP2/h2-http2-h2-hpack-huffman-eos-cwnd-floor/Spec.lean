namespace Autoprize

def PH2HpackHuffmanEos6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 8

def Statement : Prop :=
  ∀ cwnd : Nat, 8 ≤ PH2HpackHuffmanEos6OnLoss cwnd

end Autoprize
