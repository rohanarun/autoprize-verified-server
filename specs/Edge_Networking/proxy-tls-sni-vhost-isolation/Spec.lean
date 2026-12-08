namespace Autoprize

def routeVhost (allowedVhosts : List Nat) (sniHost httpHost : Nat) : Option Nat :=
  if sniHost == httpHost && decide (httpHost ∈ allowedVhosts) then
    some httpHost
  else
    none

def Statement : Prop :=
  ∀ (allowedVhosts : List Nat) (sniHost httpHost : Nat),
    (∀ target : Nat, routeVhost allowedVhosts sniHost httpHost = some target →
      target = sniHost ∧ target = httpHost ∧ target ∈ allowedVhosts) ∧
    (sniHost ≠ httpHost → routeVhost allowedVhosts sniHost httpHost = none)

end Autoprize