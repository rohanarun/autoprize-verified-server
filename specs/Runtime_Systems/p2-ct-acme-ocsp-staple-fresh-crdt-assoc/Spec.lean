namespace Autoprize

def POcspStapleFresh7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    POcspStapleFresh7Join (POcspStapleFresh7Join a b) c = POcspStapleFresh7Join a (POcspStapleFresh7Join b c) ∧
    POcspStapleFresh7Join a a = a

end Autoprize
