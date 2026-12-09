namespace Autoprize

def PHttp11HeaderSpace0FramingOk (hasCL hasTE : Bool) : Bool := !(hasCL && hasTE)

def Statement : Prop :=
  ∀ hasCL hasTE : Bool, PHttp11HeaderSpace0FramingOk hasCL hasTE = true → ¬ (hasCL = true ∧ hasTE = true)

end Autoprize
