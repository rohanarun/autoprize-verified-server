namespace Autoprize

def entryMatches (entrySelectors workloadSelectors : List Nat) : Bool :=
  entrySelectors.all (fun s => workloadSelectors.contains s)

def Statement : Prop :=
  (∀ (s : Nat) (entry wl : List Nat),
    entryMatches (s :: entry) wl = true → entryMatches entry wl = true) ∧
  (∀ (s : Nat) (entry wl : List Nat),
    entryMatches entry wl = true → entryMatches entry (s :: wl) = true) ∧
  (∀ (wl : List Nat),
    entryMatches wl wl = true)

end Autoprize
