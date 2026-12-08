namespace Autoprize

structure MvccVer where
  xmin : Nat
  xmax : Option Nat

def isVisible (snap : Nat) (v : MvccVer) : Prop :=
  v.xmin ≤ snap ∧
  match v.xmax with
  | none => True
  | some d => snap < d

def surviveGC (minSnap : Nat) (v : MvccVer) : Bool :=
  match v.xmax with
  | none => true
  | some d => decide (minSnap ≤ d)

def Statement : Prop :=
  ∀ (versions : List MvccVer) (minSnap snap : Nat) (v : MvccVer),
    minSnap ≤ snap →
    v ∈ versions →
    isVisible snap v →
    v ∈ versions.filter (surviveGC minSnap)

end Autoprize