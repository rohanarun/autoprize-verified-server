namespace Autoprize

def PEbpfStack512b8WriteEnd (v : Nat) : Nat := (v + 1) + 1

def Statement : Prop :=
  ∀ v : Nat, v % 2 = 0 →
    (v + 1) % 2 = 1 ∧ PEbpfStack512b8WriteEnd v % 2 = 0 ∧ v < PEbpfStack512b8WriteEnd v

end Autoprize
