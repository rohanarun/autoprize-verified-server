namespace Autoprize

/-- A single SSTable entry: key and optional value (none = deletion tombstone). -/
abbrev Entry := Nat × Option Nat
abbrev SSTable := List Entry

/-- Strictly ascending keys invariant for a valid SSTable. -/
def strictlySorted : SSTable -> Prop
  | [] => True
  | [_] => True
  | (k1, _) :: (k2, v2) :: rest => k1 < k2 ∧ strictlySorted ((k2, v2) :: rest)

/-- Lookup in a single SSTable: returns none if key absent, some (some v) if present, some none if tombstoned. -/
def lookupTable (t : SSTable) (k : Nat) : Option (Option Nat) :=
  match t with
  | [] => none
  | (k', v) :: rest => if k' = k then some v else lookupTable rest k

/-- Multi-level LSM-tree lookup: newest level (head) takes precedence. -/
def lsmGet (levels : List SSTable) (k : Nat) : Option Nat :=
  match levels with
  | [] => none
  | t :: rest =>
      match lookupTable t k with
      | some v => v
      | none => lsmGet rest k

/-- Merge two sorted SSTables where upper (newer) shadows lower (older) on duplicate keys. -/
def compactTwo : SSTable -> SSTable -> SSTable
  | [], l => l
  | u, [] => u
  | (ku, vu) :: us, (kl, vl) :: ls =>
      if ku < kl then (ku, vu) :: compactTwo us ((kl, vl) :: ls)
      else if kl < ku then (kl, vl) :: compactTwo ((ku, vu) :: us) ls
      else (ku, vu) :: compactTwo us ls

/-- Compact an entire stack of SSTable levels into a single sorted SSTable. -/
def compactAll : List SSTable -> SSTable
  | [] => []
  | t :: rest => compactTwo t (compactAll rest)

/-- LSM-Tree Compaction Correctness:
    (1) compactTwo preserves strict key sorting;
    (2) compactAll produces a strictly sorted SSTable whose lookup matches lsmGet on every key. -/
def Statement : Prop :=
  (∀ u l, strictlySorted u -> strictlySorted l -> strictlySorted (compactTwo u l)) ∧
  (∀ levels : List SSTable,
    (∀ t ∈ levels, strictlySorted t) ->
    strictlySorted (compactAll levels) ∧
    ∀ k, lsmGet [compactAll levels] k = lsmGet levels k)

end Autoprize
