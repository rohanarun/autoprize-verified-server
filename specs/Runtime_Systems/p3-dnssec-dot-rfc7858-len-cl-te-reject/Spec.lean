namespace Autoprize

def PDotRfc7858Len0FramingOk (hasCL hasTE : Bool) : Bool := !(hasCL && hasTE)

def Statement : Prop :=
  ∀ hasCL hasTE : Bool, PDotRfc7858Len0FramingOk hasCL hasTE = true → ¬ (hasCL = true ∧ hasTE = true)

end Autoprize
