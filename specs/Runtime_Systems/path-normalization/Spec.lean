namespace Autoprize

/-- How a static file server resolves the segments of a request path before it touches the disk:
empty segments and "." are dropped, ".." removes the previous segment, and ".." at the root is ignored,
so a request can never climb above the served directory.  (The accumulator is kept reversed.) -/
def step (acc : List String) (s : String) : List String :=
  if s = "" ∨ s = "." then acc
  else if s = ".." then acc.drop 1
  else s :: acc

def normalize (segs : List String) : List String :=
  (segs.foldl step []).reverse

/-- Three properties a server relies on:
1. the result never contains "", "." or "..", so nothing downstream can be tricked into traversal;
2. normalizing is idempotent;
3. normalizing a prefix first changes nothing (the server may resolve a mount point, then the rest of the path). -/
def Statement : Prop :=
  (∀ segs, ∀ s ∈ normalize segs, s ≠ "" ∧ s ≠ "." ∧ s ≠ "..") ∧
  (∀ segs, normalize (normalize segs) = normalize segs) ∧
  (∀ a b, normalize (a ++ b) = normalize (normalize a ++ b))

end Autoprize
