namespace Autoprize

inductive Effect where
  | allow
  | deny
  deriving DecidableEq

structure PolicyRule where
  effect   : Effect
  action   : Nat
  resource : Nat
  deriving DecidableEq

def ruleMatches (act res : Nat) (r : PolicyRule) : Bool :=
  decide (r.action = act && r.resource = res)

def evalPolicy (rules : List PolicyRule) (act res : Nat) : Bool :=
  let hasAllow := rules.any (fun r => ruleMatches act res r && decide (r.effect = .allow))
  let hasDeny  := rules.any (fun r => ruleMatches act res r && decide (r.effect = .deny))
  hasAllow && !hasDeny

def Statement : Prop :=
  ∀ (rules : List PolicyRule) (act res : Nat),
    (∀ r, r ∈ rules -> ruleMatches act res r = true -> r.effect = .deny ->
      evalPolicy rules act res = false) ∧
    (evalPolicy rules act res = true ->
      ∃ r, r ∈ rules ∧ ruleMatches act res r = true ∧ r.effect = .allow)

end Autoprize
