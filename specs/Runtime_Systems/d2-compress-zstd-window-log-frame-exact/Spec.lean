namespace Autoprize

def PD2CompressZstdWindowLog7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressZstdWindowLog7FinishOk d e = true → d = e

end Autoprize
