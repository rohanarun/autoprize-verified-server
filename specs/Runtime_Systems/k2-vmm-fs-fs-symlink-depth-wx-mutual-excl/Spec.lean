namespace Autoprize

def PK2VmmFsFsSymlinkDepth0ValidPte (w x : Bool) : Bool := !(w && x)

def Statement : Prop :=
  ∀ w x : Bool, PK2VmmFsFsSymlinkDepth0ValidPte w x = true → ¬ (w = true ∧ x = true)

end Autoprize
