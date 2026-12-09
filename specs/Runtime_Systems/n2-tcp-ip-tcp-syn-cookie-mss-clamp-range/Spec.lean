namespace Autoprize

def PTcpSynCookie8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PTcpSynCookie8Clamp v lo hi ∧ PTcpSynCookie8Clamp v lo hi ≤ hi

end Autoprize
