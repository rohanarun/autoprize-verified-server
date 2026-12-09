namespace Autoprize

def POcspStapleFresh1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ POcspStapleFresh1UpdateTerm (POcspStapleFresh1UpdateTerm c r1) r2 ∧
    r1 ≤ POcspStapleFresh1UpdateTerm (POcspStapleFresh1UpdateTerm c r1) r2

end Autoprize
