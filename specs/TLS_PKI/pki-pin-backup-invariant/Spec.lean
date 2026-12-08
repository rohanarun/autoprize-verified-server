namespace Autoprize

abbrev PinHash := Nat

def pinsetValid (activeChain : List PinHash) (pinset : List PinHash) : Prop :=
  (∃ p, p ∈ pinset ∧ p ∈ activeChain) ∧
  (∃ b, b ∈ pinset ∧ b ∉ activeChain)

def Statement : Prop :=
  ∀ (activeChain pinset : List PinHash) (b b2 : PinHash),
    pinsetValid activeChain pinset →
    b ∈ pinset →
    b ∉ activeChain →
    b2 ≠ b →
    pinsetValid [b] (b2 :: pinset)

end Autoprize
