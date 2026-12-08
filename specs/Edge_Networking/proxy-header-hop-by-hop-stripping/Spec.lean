namespace Autoprize

structure Header where
  name : Nat
  val : Nat
  deriving DecidableEq, Repr

def isStandardHopByHop (name : Nat) : Bool :=
  name == 1 || name == 2 || name == 3 || name == 4

def isHopByHop (connListed : List Nat) (h : Header) : Bool :=
  isStandardHopByHop h.name || decide (h.name ∈ connListed)

def stripHopByHop (connListed : List Nat) (hdrs : List Header) : List Header :=
  hdrs.filter (fun h => !isHopByHop connListed h)

def Statement : Prop :=
  ∀ (connListed : List Nat) (hdrs : List Header) (h : Header),
    (h ∈ stripHopByHop connListed hdrs ↔
      h ∈ hdrs ∧ isStandardHopByHop h.name = false ∧ h.name ∉ connListed)

end Autoprize