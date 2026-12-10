namespace Autoprize

def PD2CompressZlibAdler327FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressZlibAdler327FinishOk d e = true → d = e

end Autoprize
