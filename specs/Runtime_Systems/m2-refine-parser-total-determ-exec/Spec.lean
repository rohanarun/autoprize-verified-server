namespace Autoprize

def PM2RefineParserTotal7Trans (st inp : Nat) : Nat := (st + inp) % 4096

def Statement : Prop :=
  ∀ s1 s2 i1 i2 : Nat, s1 = s2 → i1 = i2 →
    PM2RefineParserTotal7Trans s1 i1 = PM2RefineParserTotal7Trans s2 i2 ∧ PM2RefineParserTotal7Trans s1 i1 < 4096

end Autoprize
