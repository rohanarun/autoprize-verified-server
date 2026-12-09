namespace Autoprize

def POcspResponderEku1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ POcspResponderEku1UpdateTerm (POcspResponderEku1UpdateTerm c r1) r2 ∧
    r1 ≤ POcspResponderEku1UpdateTerm (POcspResponderEku1UpdateTerm c r1) r2

end Autoprize
