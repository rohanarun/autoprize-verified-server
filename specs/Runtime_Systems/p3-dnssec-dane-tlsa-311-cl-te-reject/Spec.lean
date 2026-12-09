namespace Autoprize

def PDaneTlsa3110FramingOk (hasCL hasTE : Bool) : Bool := !(hasCL && hasTE)

def Statement : Prop :=
  ∀ hasCL hasTE : Bool, PDaneTlsa3110FramingOk hasCL hasTE = true → ¬ (hasCL = true ∧ hasTE = true)

end Autoprize
