namespace Autoprize

def POcspResponderEku6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, POcspResponderEku6Join a b = POcspResponderEku6Join b a

end Autoprize
