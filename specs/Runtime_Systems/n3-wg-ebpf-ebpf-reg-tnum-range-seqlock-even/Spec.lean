namespace Autoprize

def PEbpfRegTnumRange8WriteEnd (v : Nat) : Nat := (v + 1) + 1

def Statement : Prop :=
  ∀ v : Nat, v % 2 = 0 →
    (v + 1) % 2 = 1 ∧ PEbpfRegTnumRange8WriteEnd v % 2 = 0 ∧ v < PEbpfRegTnumRange8WriteEnd v

end Autoprize
