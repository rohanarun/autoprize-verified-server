namespace Autoprize

def validHuffmanPad (bits : List Bool) : Bool :=
  decide (bits.length <= 7) && bits.all id

def Statement : Prop :=
  (∀ (bits : List Bool),
    validHuffmanPad bits = true ↔ (bits.length <= 7 ∧ ∀ b, b ∈ bits → b = true)) ∧
  (∀ (n : Nat), 8 <= n → validHuffmanPad (List.replicate n true) = false)

end Autoprize
