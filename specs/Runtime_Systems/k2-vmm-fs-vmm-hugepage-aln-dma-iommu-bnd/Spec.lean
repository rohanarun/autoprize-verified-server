namespace Autoprize

def PK2VmmFsVmmHugepageAln9DmaOk (off len cap : Nat) : Bool := decide (off + len ≤ cap)

def Statement : Prop :=
  ∀ base off len cap : Nat, PK2VmmFsVmmHugepageAln9DmaOk off len cap = true →
    base + off + len ≤ base + cap

end Autoprize
