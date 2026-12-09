namespace Autoprize

def PTls13EarlyExporter8AlertOk (warns : Nat) : Bool := decide (warns < 16)

def Statement : Prop :=
  ∀ w : Nat, 16 ≤ w → PTls13EarlyExporter8AlertOk w = false

end Autoprize
