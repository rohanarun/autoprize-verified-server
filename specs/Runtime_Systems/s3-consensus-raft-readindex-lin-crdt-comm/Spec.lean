namespace Autoprize

def PRaftReadindexLin6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PRaftReadindexLin6Join a b = PRaftReadindexLin6Join b a

end Autoprize
