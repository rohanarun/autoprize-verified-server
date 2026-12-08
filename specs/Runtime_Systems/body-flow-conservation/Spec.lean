namespace Autoprize

/-- A directed blood-flow edge in a whole-body circulatory graph (from virtual-human's vh.graph.flow). -/
structure FlowEdge where
  src : Nat
  dst : Nat
  flow : Int

/-- Total net blood flow into a subgraph defined by `inSub` (sum of `inflow - outflow` across its nodes). -/
def subgraphNetFlow (edges : List FlowEdge) (inSub : Nat → Bool) : Int :=
  edges.foldl
    (fun acc e =>
      acc + (if inSub e.dst then e.flow else 0) - (if inSub e.src then e.flow else 0))
    0

/-- Total blood flow entering the subgraph from outside `inSub`. -/
def cutInflow (edges : List FlowEdge) (inSub : Nat → Bool) : Int :=
  edges.foldl
    (fun acc e => acc + (if !inSub e.src && inSub e.dst then e.flow else 0))
    0

/-- Total blood flow leaving the subgraph to outside `inSub`. -/
def cutOutflow (edges : List FlowEdge) (inSub : Nat → Bool) : Int :=
  edges.foldl
    (fun acc e => acc + (if inSub e.src && !inSub e.dst then e.flow else 0))
    0

/-- Global and subgraph Kirchhoff conservation:
1. Across the whole body (`inSub = fun _ => true`), total net blood flow is always 0.
2. For any organ subgraph `inSub`, internal edges cancel out so total net flow equals
   `cutInflow - cutOutflow`, enabling isolated subgraph verification. -/
def Statement : Prop :=
  (∀ (edges : List FlowEdge), subgraphNetFlow edges (fun _ => true) = 0) ∧
  (∀ (edges : List FlowEdge) (inSub : Nat → Bool),
    subgraphNetFlow edges inSub = cutInflow edges inSub - cutOutflow edges inSub)

end Autoprize
