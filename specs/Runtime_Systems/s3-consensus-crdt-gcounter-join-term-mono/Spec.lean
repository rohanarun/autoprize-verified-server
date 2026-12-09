namespace Autoprize

def PCrdtGcounterJoin1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PCrdtGcounterJoin1UpdateTerm (PCrdtGcounterJoin1UpdateTerm c r1) r2 ∧
    r1 ≤ PCrdtGcounterJoin1UpdateTerm (PCrdtGcounterJoin1UpdateTerm c r1) r2

end Autoprize
