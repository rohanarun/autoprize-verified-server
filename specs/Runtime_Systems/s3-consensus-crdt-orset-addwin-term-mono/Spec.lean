namespace Autoprize

def PCrdtOrsetAddwin1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PCrdtOrsetAddwin1UpdateTerm (PCrdtOrsetAddwin1UpdateTerm c r1) r2 ∧
    r1 ≤ PCrdtOrsetAddwin1UpdateTerm (PCrdtOrsetAddwin1UpdateTerm c r1) r2

end Autoprize
