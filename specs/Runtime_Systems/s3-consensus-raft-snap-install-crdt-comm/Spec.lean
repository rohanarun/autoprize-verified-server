namespace Autoprize

def PRaftSnapInstall6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PRaftSnapInstall6Join a b = PRaftSnapInstall6Join b a

end Autoprize
