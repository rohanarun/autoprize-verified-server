namespace Autoprize

def hpackLookup (stat dyn : List Nat) (idx : Nat) : Option Nat :=
  if idx = 0 then none
  else if idx ≤ stat.length then stat[idx - 1]?
  else dyn[idx - stat.length - 1]?

def Statement : Prop :=
  (∀ stat dyn, hpackLookup stat dyn 0 = none) ∧
  (∀ stat dyn idx, 1 ≤ idx -> idx ≤ stat.length ->
    hpackLookup stat dyn idx = stat[idx - 1]?) ∧
  (∀ stat dyn idx, stat.length < idx -> idx ≤ stat.length + dyn.length ->
    hpackLookup stat dyn idx = dyn[idx - stat.length - 1]?) ∧
  (∀ stat dyn idx, stat.length + dyn.length < idx ->
    hpackLookup stat dyn idx = none)

end Autoprize
