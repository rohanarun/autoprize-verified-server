namespace Autoprize

structure CidrRule where
  net : Nat
  maskLen : Nat
  deriving DecidableEq, Repr

def ruleMatches (ip : Nat) (r : CidrRule) : Bool :=
  decide (ip / (2 ^ (32 - r.maskLen)) = r.net / (2 ^ (32 - r.maskLen)))

def allowedByList (bl : List CidrRule) (ip : Nat) : Bool :=
  bl.all (fun r => !ruleMatches ip r)

def Statement : Prop :=
  ∀ (bl1 bl2 : List CidrRule) (ip : Nat),
    allowedByList (bl1 ++ bl2) ip = (allowedByList bl1 ip && allowedByList bl2 ip)

end Autoprize