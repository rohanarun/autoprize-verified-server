namespace Autoprize

def PCrdtGcounterJoin7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCrdtGcounterJoin7Join (PCrdtGcounterJoin7Join a b) c = PCrdtGcounterJoin7Join a (PCrdtGcounterJoin7Join b c) ∧
    PCrdtGcounterJoin7Join a a = a

end Autoprize
