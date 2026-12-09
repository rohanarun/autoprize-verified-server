namespace Autoprize

def PCrlDeltaMerge1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PCrlDeltaMerge1UpdateTerm (PCrlDeltaMerge1UpdateTerm c r1) r2 ∧
    r1 ≤ PCrlDeltaMerge1UpdateTerm (PCrlDeltaMerge1UpdateTerm c r1) r2

end Autoprize
