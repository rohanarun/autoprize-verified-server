namespace Autoprize

structure LogField where
  keyId : Nat
  valId : Nat
  deriving DecidableEq

def redactField (sensitive : List Nat) (redactedVal : Nat) (f : LogField) : LogField :=
  if sensitive.contains f.keyId then { f with valId := redactedVal } else f

def redactRecord (sensitive : List Nat) (redactedVal : Nat) (fields : List LogField) : List LogField :=
  fields.map (redactField sensitive redactedVal)

def Statement : Prop :=
  ∀ (sensitive : List Nat) (redactedVal : Nat) (fields : List LogField),
    (∀ f, f ∈ redactRecord sensitive redactedVal fields ->
      sensitive.contains f.keyId = true -> f.valId = redactedVal) ∧
    (∀ f, f ∈ fields ->
      sensitive.contains f.keyId = false ->
      f ∈ redactRecord sensitive redactedVal fields)

end Autoprize
