namespace Autoprize

def POcspNonceBind6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, POcspNonceBind6Join a b = POcspNonceBind6Join b a

end Autoprize
