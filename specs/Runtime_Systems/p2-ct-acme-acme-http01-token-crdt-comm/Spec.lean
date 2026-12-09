namespace Autoprize

def PAcmeHttp01Token6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PAcmeHttp01Token6Join a b = PAcmeHttp01Token6Join b a

end Autoprize
