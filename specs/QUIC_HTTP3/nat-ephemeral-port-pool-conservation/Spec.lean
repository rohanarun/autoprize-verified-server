namespace Autoprize

structure PortPool where
  free : List Nat
  allocated : List Nat
  deriving DecidableEq, Repr

def listNoDup : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ listNoDup xs

def poolValid (p : PortPool) : Prop :=
  listNoDup p.free ∧ listNoDup p.allocated ∧
  (∀ x : Nat, x ∈ p.free → x ∉ p.allocated)

inductive PoolStep : PortPool → PortPool → Prop where
  | alloc (x : Nat) (fs allocs : List Nat) :
      PoolStep { free := x :: fs, allocated := allocs } { free := fs, allocated := x :: allocs }
  | release (x : Nat) (fs allocs : List Nat) :
      PoolStep { free := fs, allocated := x :: allocs } { free := x :: fs, allocated := allocs }

inductive PoolReach : PortPool → PortPool → Prop where
  | refl (p : PortPool) : PoolReach p p
  | step {p1 p2 p3 : PortPool} : PoolStep p1 p2 → PoolReach p2 p3 → PoolReach p1 p3

def Statement : Prop :=
  ∀ p0 p1 : PortPool,
    poolValid p0 →
    PoolReach p0 p1 →
    poolValid p1 ∧ p1.free.length + p1.allocated.length = p0.free.length + p0.allocated.length

end Autoprize