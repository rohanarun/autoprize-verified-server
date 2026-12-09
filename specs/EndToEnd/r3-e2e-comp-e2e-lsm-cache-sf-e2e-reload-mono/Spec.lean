namespace Autoprize

def PE2eLsmCacheSf5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eLsmCacheSf5ServedGen g r ∧ r ≤ PE2eLsmCacheSf5ServedGen g r

end Autoprize
