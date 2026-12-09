namespace Autoprize

def PCrdtOrsetAddwin6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCrdtOrsetAddwin6Join a b = PCrdtOrsetAddwin6Join b a

end Autoprize
