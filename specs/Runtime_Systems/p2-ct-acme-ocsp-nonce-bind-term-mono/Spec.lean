namespace Autoprize

def POcspNonceBind1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ POcspNonceBind1UpdateTerm (POcspNonceBind1UpdateTerm c r1) r2 ∧
    r1 ≤ POcspNonceBind1UpdateTerm (POcspNonceBind1UpdateTerm c r1) r2

end Autoprize
