namespace Autoprize

def PD2CompressZstdFseTable7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressZstdFseTable7FinishOk d e = true → d = e

end Autoprize
