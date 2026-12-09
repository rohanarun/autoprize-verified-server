namespace Autoprize

def POcspMustStaple7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    POcspMustStaple7Join (POcspMustStaple7Join a b) c = POcspMustStaple7Join a (POcspMustStaple7Join b c) ∧
    POcspMustStaple7Join a a = a

end Autoprize
