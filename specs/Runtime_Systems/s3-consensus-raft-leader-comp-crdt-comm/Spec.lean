namespace Autoprize

def PRaftLeaderComp6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PRaftLeaderComp6Join a b = PRaftLeaderComp6Join b a

end Autoprize
