namespace Autoprize

def PHlcCausality1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PHlcCausality1UpdateTerm (PHlcCausality1UpdateTerm c r1) r2 ∧
    r1 ≤ PHlcCausality1UpdateTerm (PHlcCausality1UpdateTerm c r1) r2

end Autoprize
