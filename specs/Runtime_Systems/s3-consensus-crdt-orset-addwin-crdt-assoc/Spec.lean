namespace Autoprize

def PCrdtOrsetAddwin7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCrdtOrsetAddwin7Join (PCrdtOrsetAddwin7Join a b) c = PCrdtOrsetAddwin7Join a (PCrdtOrsetAddwin7Join b c) ∧
    PCrdtOrsetAddwin7Join a a = a

end Autoprize
