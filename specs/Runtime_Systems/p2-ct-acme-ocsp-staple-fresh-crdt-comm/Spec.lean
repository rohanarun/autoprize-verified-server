namespace Autoprize

def POcspStapleFresh6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, POcspStapleFresh6Join a b = POcspStapleFresh6Join b a

end Autoprize
