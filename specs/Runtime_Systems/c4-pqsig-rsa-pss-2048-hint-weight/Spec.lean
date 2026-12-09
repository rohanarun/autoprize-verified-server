namespace Autoprize

def PRsaPss20486ValidHints (ones : Nat) : Bool := decide (ones ≤ 32)

def Statement : Prop :=
  ∀ a b : Nat, PRsaPss20486ValidHints (a + b) = true →
    PRsaPss20486ValidHints a = true ∧ PRsaPss20486ValidHints b = true

end Autoprize
