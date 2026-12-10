namespace Autoprize

def PD2CompressStreamFlushEof7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressStreamFlushEof7FinishOk d e = true → d = e

end Autoprize
