namespace Autoprize

def POcspMustStaple1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ POcspMustStaple1UpdateTerm (POcspMustStaple1UpdateTerm c r1) r2 ∧
    r1 ≤ POcspMustStaple1UpdateTerm (POcspMustStaple1UpdateTerm c r1) r2

end Autoprize
