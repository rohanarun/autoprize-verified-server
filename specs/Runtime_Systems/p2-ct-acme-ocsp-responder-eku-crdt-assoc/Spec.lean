namespace Autoprize

def POcspResponderEku7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    POcspResponderEku7Join (POcspResponderEku7Join a b) c = POcspResponderEku7Join a (POcspResponderEku7Join b c) ∧
    POcspResponderEku7Join a a = a

end Autoprize
