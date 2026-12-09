namespace Autoprize

def PCtSthMonotonic1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PCtSthMonotonic1UpdateTerm (PCtSthMonotonic1UpdateTerm c r1) r2 ∧
    r1 ≤ PCtSthMonotonic1UpdateTerm (PCtSthMonotonic1UpdateTerm c r1) r2

end Autoprize
