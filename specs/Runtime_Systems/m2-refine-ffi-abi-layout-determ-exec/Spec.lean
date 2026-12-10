namespace Autoprize

def PM2RefineFfiAbiLayout7Trans (st inp : Nat) : Nat := (st + inp) % 64

def Statement : Prop :=
  ∀ s1 s2 i1 i2 : Nat, s1 = s2 → i1 = i2 →
    PM2RefineFfiAbiLayout7Trans s1 i1 = PM2RefineFfiAbiLayout7Trans s2 i2 ∧ PM2RefineFfiAbiLayout7Trans s1 i1 < 64

end Autoprize
