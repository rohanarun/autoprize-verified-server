namespace Autoprize

def PTcpRstSeqInwin8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PTcpRstSeqInwin8Clamp v lo hi ∧ PTcpRstSeqInwin8Clamp v lo hi ≤ hi

end Autoprize
