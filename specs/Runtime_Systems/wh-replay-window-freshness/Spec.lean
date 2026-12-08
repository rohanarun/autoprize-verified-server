namespace Autoprize

structure ReplayGuard where
  seen : List Nat

def acceptWebhook (tol now ts eventId : Nat) (g : ReplayGuard) : ReplayGuard × Bool :=
  if now ≤ ts + tol && ts ≤ now + tol && !(g.seen.contains eventId) then
    ({ seen := eventId :: g.seen }, true)
  else
    (g, false)

def Statement : Prop :=
  ∀ (tol now ts eventId : Nat) (g : ReplayGuard),
    ((acceptWebhook tol now ts eventId g).2 = true ->
      now ≤ ts + tol ∧ ts ≤ now + tol ∧ eventId ∉ g.seen ∧
      (acceptWebhook tol now ts eventId (acceptWebhook tol now ts eventId g).1).2 = false)

end Autoprize
