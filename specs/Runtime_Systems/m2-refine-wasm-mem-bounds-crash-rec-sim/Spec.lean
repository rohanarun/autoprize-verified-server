namespace Autoprize

def PM2RefineWasmMemBounds8Recover (diskLsn memLsn : Nat) : Nat × Nat := (diskLsn, diskLsn)

def Statement : Prop :=
  ∀ d m : Nat,
    let r := PM2RefineWasmMemBounds8Recover d m
    PM2RefineWasmMemBounds8Recover r.1 r.2 = r

end Autoprize
