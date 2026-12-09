namespace Autoprize

def PAcmeDns01Txt7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PAcmeDns01Txt7Join (PAcmeDns01Txt7Join a b) c = PAcmeDns01Txt7Join a (PAcmeDns01Txt7Join b c) ∧
    PAcmeDns01Txt7Join a a = a

end Autoprize
