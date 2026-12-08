namespace Autoprize

def nsecDenies (owner next q : Nat) : Bool :=
  if owner < next then
    decide (owner < q) && decide (q < next)
  else if next < owner then
    decide (owner < q) || decide (q < next)
  else
    false

def Statement : Prop :=
  (∀ (owner next : Nat), nsecDenies owner next owner = false) ∧
  (∀ (owner next : Nat), nsecDenies owner next next = false) ∧
  (∀ (owner next q : Nat), owner < q → q < next → nsecDenies owner next q = true) ∧
  (∀ (owner next q : Nat), next < owner → (owner < q ∨ q < next) → nsecDenies owner next q = true)

end Autoprize
