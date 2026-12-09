namespace Autoprize

def PRsaPss40966ValidHints (ones : Nat) : Bool := decide (ones ≤ 64)

def Statement : Prop :=
  ∀ a b : Nat, PRsaPss40966ValidHints (a + b) = true →
    PRsaPss40966ValidHints a = true ∧ PRsaPss40966ValidHints b = true

end Autoprize
