namespace Autoprize

/-- A directed vascular edge between organ compartments in a whole-body PBPK graph
(from virtual-human's vh.graph and vh.body). -/
structure OrganEdge where
  src : Nat
  dst : Nat

def gut : Nat := 0
def portalVein : Nat := 1
def liver : Nat := 2

/-- A valid directed path through the organ graph. -/
def ValidPath (edges : List OrganEdge) : List Nat → Prop
  | [] => True
  | [_] => True
  | u :: v :: rest => ⟨u, v⟩ ∈ edges ∧ ValidPath edges (v :: rest)

/-- Anatomical first-pass routing invariant: all outflow from the gut enters the portal vein,
and all outflow from the portal vein enters the liver. -/
def FirstPassTopology (edges : List OrganEdge) : Prop :=
  (∀ e ∈ edges, e.src = gut → e.dst = portalVein) ∧
  (∀ e ∈ edges, e.src = portalVein → e.dst = liver)

/-- First-pass hepatic metabolism from topology alone:
any valid path starting at the gut and ending at a systemic organ (neither gut nor portal vein)
must pass through the liver. -/
def Statement : Prop :=
  ∀ (edges : List OrganEdge) (p : List Nat) (target : Nat),
    FirstPassTopology edges →
    ValidPath edges p →
    p.head? = some gut →
    p.getLast? = some target →
    target ≠ gut →
    target ≠ portalVein →
    liver ∈ p

end Autoprize
