namespace Autoprize

def PM2RefineSerializerLen7Trans (st inp : Nat) : Nat := (st + inp) % 4096

def Statement : Prop :=
  ∀ s1 s2 i1 i2 : Nat, s1 = s2 → i1 = i2 →
    PM2RefineSerializerLen7Trans s1 i1 = PM2RefineSerializerLen7Trans s2 i2 ∧ PM2RefineSerializerLen7Trans s1 i1 < 4096

end Autoprize
