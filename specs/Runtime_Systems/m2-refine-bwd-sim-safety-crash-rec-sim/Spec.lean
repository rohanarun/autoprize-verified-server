namespace Autoprize

def PM2RefineBwdSimSafety8Recover (diskLsn memLsn : Nat) : Nat × Nat := (diskLsn, diskLsn)

def Statement : Prop :=
  ∀ d m : Nat,
    let r := PM2RefineBwdSimSafety8Recover d m
    PM2RefineBwdSimSafety8Recover r.1 r.2 = r

end Autoprize
