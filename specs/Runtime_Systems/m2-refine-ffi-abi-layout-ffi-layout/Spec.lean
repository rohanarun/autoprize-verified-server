namespace Autoprize

def PM2RefineFfiAbiLayout6Off2 (sz1 : Nat) : Nat := ((sz1 + 8 - 1) / 8) * 8

def Statement : Prop :=
  ∀ sz1 sz2 : Nat, sz1 ≤ PM2RefineFfiAbiLayout6Off2 sz1 ∧ PM2RefineFfiAbiLayout6Off2 sz1 + sz2 ≤ PM2RefineFfiAbiLayout6Off2 sz1 + sz2 ∧ PM2RefineFfiAbiLayout6Off2 sz1 % 8 = 0

end Autoprize
