namespace Autoprize

def PFeatureFlagBuck6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PFeatureFlagBuck6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PFeatureFlagBuck6Drain n n = 0

end Autoprize
