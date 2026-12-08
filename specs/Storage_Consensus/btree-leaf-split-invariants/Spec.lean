namespace Autoprize

abbrev Page := List (Nat × Nat)   -- (key, val)

def sortedPage : Page -> Prop
  | [] => True
  | [_] => True
  | (k1, _) :: (k2, v2) :: rest => k1 < k2 ∧ sortedPage ((k2, v2) :: rest)

def insertPage (k v : Nat) : Page -> Page
  | [] => [(k, v)]
  | (k', v') :: rest =>
      if k < k' then (k, v) :: (k', v') :: rest
      else if k' < k then (k', v') :: insertPage k v rest
      else (k, v) :: rest

def lookupPage (k : Nat) : Page -> Option Nat
  | [] => none
  | (k', v') :: rest => if k' = k then some v' else lookupPage k rest

def splitPage (p : Page) : Page × Page :=
  let mid := p.length / 2
  (p.take mid, p.drop mid)

/-- B-Tree Leaf Insert & Split Correctness:
    (1) insertPage preserves strict sorting and exact lookup semantics;
    (2) splitPage on any sorted page yields two strictly sorted halves where every left key < every right key,
        and lookup in left ++ right equals lookup in the original page. -/
def Statement : Prop :=
  (∀ p k v, sortedPage p ->
    sortedPage (insertPage k v p) ∧
    lookupPage k (insertPage k v p) = some v ∧
    ∀ k', k' ≠ k -> lookupPage k' (insertPage k v p) = lookupPage k' p) ∧
  (∀ p, sortedPage p ->
    let sp := splitPage p
    sortedPage sp.1 ∧
    sortedPage sp.2 ∧
    (∀ kl vl, (kl, vl) ∈ sp.1 -> ∀ kr vr, (kr, vr) ∈ sp.2 -> kl < kr) ∧
    ∀ k, lookupPage k (sp.1 ++ sp.2) = lookupPage k p)

end Autoprize
