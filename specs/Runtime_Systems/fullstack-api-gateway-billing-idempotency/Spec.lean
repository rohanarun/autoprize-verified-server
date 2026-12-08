namespace Autoprize

structure BillingGw where
  balance  : Nat
  billed   : Nat
  seenKeys : List Nat

def stepGw (s : BillingGw) (req : Nat × Nat) : BillingGw :=
  let k := req.1
  let c := req.2
  if s.seenKeys.contains k then
    s
  else if c ≤ s.balance then
    { balance := s.balance - c, billed := s.billed + c, seenKeys := k :: s.seenKeys }
  else
    s

def runGw (initBal : Nat) (reqs : List (Nat × Nat)) : BillingGw :=
  reqs.foldl stepGw { balance := initBal, billed := 0, seenKeys := [] }

def Statement : Prop :=
  ∀ (initBal : Nat) (reqs : List (Nat × Nat)),
    let sf := runGw initBal reqs
    sf.balance + sf.billed = initBal ∧
    ∀ k c, k ∈ sf.seenKeys -> stepGw sf (k, c) = sf

end Autoprize
