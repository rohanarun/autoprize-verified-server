namespace Autoprize

def PAcmeDns01Txt6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PAcmeDns01Txt6Join a b = PAcmeDns01Txt6Join b a

end Autoprize
