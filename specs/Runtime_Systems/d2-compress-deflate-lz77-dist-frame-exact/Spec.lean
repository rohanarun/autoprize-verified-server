namespace Autoprize

def PD2CompressDeflateLz77Dist7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressDeflateLz77Dist7FinishOk d e = true → d = e

end Autoprize
