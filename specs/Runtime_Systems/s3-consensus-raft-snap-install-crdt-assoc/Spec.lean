namespace Autoprize

def PRaftSnapInstall7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PRaftSnapInstall7Join (PRaftSnapInstall7Join a b) c = PRaftSnapInstall7Join a (PRaftSnapInstall7Join b c) ∧
    PRaftSnapInstall7Join a a = a

end Autoprize
