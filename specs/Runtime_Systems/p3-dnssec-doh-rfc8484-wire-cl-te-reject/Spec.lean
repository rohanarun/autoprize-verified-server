namespace Autoprize

def PDohRfc8484Wire0FramingOk (hasCL hasTE : Bool) : Bool := !(hasCL && hasTE)

def Statement : Prop :=
  ∀ hasCL hasTE : Bool, PDohRfc8484Wire0FramingOk hasCL hasTE = true → ¬ (hasCL = true ∧ hasTE = true)

end Autoprize
