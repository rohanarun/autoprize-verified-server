namespace Autoprize

def PH2HpackHuffmanEos2Refill (tokens added : Nat) : Nat := min (tokens + added) 256

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 256 →
    t ≤ PH2HpackHuffmanEos2Refill t a ∧ PH2HpackHuffmanEos2Refill t a ≤ 256

end Autoprize
