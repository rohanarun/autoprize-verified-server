namespace Autoprize

def PFeatureFlagBuck3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PFeatureFlagBuck3ApplyRec (PFeatureFlagBuck3ApplyRec cur recLsn) recLsn = PFeatureFlagBuck3ApplyRec cur recLsn

end Autoprize
