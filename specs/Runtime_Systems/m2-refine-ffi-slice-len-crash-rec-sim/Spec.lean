namespace Autoprize

def PM2RefineFfiSliceLen8Recover (diskLsn memLsn : Nat) : Nat × Nat := (diskLsn, diskLsn)

def Statement : Prop :=
  ∀ d m : Nat,
    let r := PM2RefineFfiSliceLen8Recover d m
    PM2RefineFfiSliceLen8Recover r.1 r.2 = r

end Autoprize
