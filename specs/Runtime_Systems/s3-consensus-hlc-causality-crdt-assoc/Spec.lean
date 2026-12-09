namespace Autoprize

def PHlcCausality7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PHlcCausality7Join (PHlcCausality7Join a b) c = PHlcCausality7Join a (PHlcCausality7Join b c) ∧
    PHlcCausality7Join a a = a

end Autoprize
