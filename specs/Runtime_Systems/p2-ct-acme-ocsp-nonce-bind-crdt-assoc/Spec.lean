namespace Autoprize

def POcspNonceBind7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    POcspNonceBind7Join (POcspNonceBind7Join a b) c = POcspNonceBind7Join a (POcspNonceBind7Join b c) ∧
    POcspNonceBind7Join a a = a

end Autoprize
