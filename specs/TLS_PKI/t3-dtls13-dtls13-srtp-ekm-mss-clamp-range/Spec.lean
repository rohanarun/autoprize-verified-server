namespace Autoprize

def PDtls13SrtpEkm8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PDtls13SrtpEkm8Clamp v lo hi ∧ PDtls13SrtpEkm8Clamp v lo hi ≤ hi

end Autoprize
