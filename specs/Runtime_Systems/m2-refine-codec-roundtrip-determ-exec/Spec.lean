namespace Autoprize

def PM2RefineCodecRoundtrip7Trans (st inp : Nat) : Nat := (st + inp) % 256

def Statement : Prop :=
  ∀ s1 s2 i1 i2 : Nat, s1 = s2 → i1 = i2 →
    PM2RefineCodecRoundtrip7Trans s1 i1 = PM2RefineCodecRoundtrip7Trans s2 i2 ∧ PM2RefineCodecRoundtrip7Trans s1 i1 < 256

end Autoprize
