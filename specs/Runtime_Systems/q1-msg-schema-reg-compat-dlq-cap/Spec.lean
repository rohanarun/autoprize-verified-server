namespace Autoprize

def PQ1MsgSchemaRegCompat2ToDlq (attempts : Nat) : Bool := decide (64 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 64 ≤ a → PQ1MsgSchemaRegCompat2ToDlq a = true

end Autoprize
