namespace Autoprize

def PTcpTfoCookie8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PTcpTfoCookie8Clamp v lo hi ∧ PTcpTfoCookie8Clamp v lo hi ≤ hi

end Autoprize
