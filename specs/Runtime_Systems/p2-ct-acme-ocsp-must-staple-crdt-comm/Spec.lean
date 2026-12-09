namespace Autoprize

def POcspMustStaple6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, POcspMustStaple6Join a b = POcspMustStaple6Join b a

end Autoprize
