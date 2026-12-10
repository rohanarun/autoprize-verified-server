namespace Autoprize

def PD2CompressGzipHdrCrc7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressGzipHdrCrc7FinishOk d e = true → d = e

end Autoprize
