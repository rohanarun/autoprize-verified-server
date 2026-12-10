namespace Autoprize

def PD2CompressGzipConcatCap7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressGzipConcatCap7FinishOk d e = true → d = e

end Autoprize
