namespace Autoprize

def PTls13KtlsRxOffload8AlertOk (warns : Nat) : Bool := decide (warns < 64)

def Statement : Prop :=
  ∀ w : Nat, 64 ≤ w → PTls13KtlsRxOffload8AlertOk w = false

end Autoprize
