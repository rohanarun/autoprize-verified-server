namespace Autoprize

def PRaftSnapInstall1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PRaftSnapInstall1UpdateTerm (PRaftSnapInstall1UpdateTerm c r1) r2 ∧
    r1 ≤ PRaftSnapInstall1UpdateTerm (PRaftSnapInstall1UpdateTerm c r1) r2

end Autoprize
