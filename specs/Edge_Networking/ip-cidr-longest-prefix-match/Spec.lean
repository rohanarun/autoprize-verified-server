namespace Autoprize

structure Rule where
  netPrefix : Nat
  prefixLen : Nat   -- 0..32
  nextHop   : Nat
  deriving DecidableEq

def cidrMatch (ip : Nat) (r : Rule) : Bool :=
  decide (r.prefixLen ≤ 32 ∧ ip / (2 ^ (32 - r.prefixLen)) = r.netPrefix / (2 ^ (32 - r.prefixLen)))

def lookupLPM (ip : Nat) : List Rule -> Option Rule
  | [] => none
  | r :: rest =>
      let tailBest := lookupLPM ip rest
      if cidrMatch ip r then
        match tailBest with
        | none => some r
        | some b => if r.prefixLen ≥ b.prefixLen then some r else some b
      else tailBest

def Statement : Prop :=
  ∀ (ip : Nat) (rules : List Rule),
    (∀ best, lookupLPM ip rules = some best ->
      best ∈ rules ∧ cidrMatch ip best = true ∧
      ∀ r ∈ rules, cidrMatch ip r = true -> r.prefixLen ≤ best.prefixLen) ∧
    (lookupLPM ip rules = none -> ∀ r ∈ rules, cidrMatch ip r = false)

end Autoprize
