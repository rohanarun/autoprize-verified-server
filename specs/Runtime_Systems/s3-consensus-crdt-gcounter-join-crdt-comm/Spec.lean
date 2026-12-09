namespace Autoprize

def PCrdtGcounterJoin6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCrdtGcounterJoin6Join a b = PCrdtGcounterJoin6Join b a

end Autoprize
