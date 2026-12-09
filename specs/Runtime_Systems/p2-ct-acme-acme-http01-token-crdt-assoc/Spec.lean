namespace Autoprize

def PAcmeHttp01Token7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PAcmeHttp01Token7Join (PAcmeHttp01Token7Join a b) c = PAcmeHttp01Token7Join a (PAcmeHttp01Token7Join b c) ∧
    PAcmeHttp01Token7Join a a = a

end Autoprize
