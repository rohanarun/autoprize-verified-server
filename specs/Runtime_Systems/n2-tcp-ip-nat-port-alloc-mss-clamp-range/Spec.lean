namespace Autoprize

def PNatPortAlloc8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PNatPortAlloc8Clamp v lo hi ∧ PNatPortAlloc8Clamp v lo hi ≤ hi

end Autoprize
