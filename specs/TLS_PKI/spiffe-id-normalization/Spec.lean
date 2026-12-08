namespace Autoprize

structure SpiffeID where
  trustDomain : Nat
  pathSegs : List Nat
  deriving DecidableEq, Repr

def validSeg (s : Nat) : Bool :=
  -- 0 = empty, 1 = ".", 2 = ".."
  decide (3 <= s)

def validSpiffeID (sid : SpiffeID) : Bool :=
  decide (3 <= sid.trustDomain) && sid.pathSegs.all validSeg

def encodeSpiffe (sid : SpiffeID) : List Nat :=
  sid.trustDomain :: sid.pathSegs

def decodeSpiffe : List Nat → Option SpiffeID
  | [] => none
  | td :: segs =>
    let sid := { trustDomain := td, pathSegs := segs }
    if validSpiffeID sid then some sid else none

def Statement : Prop :=
  (∀ (sid : SpiffeID), validSpiffeID sid = true → decodeSpiffe (encodeSpiffe sid) = some sid) ∧
  (∀ (sid1 sid2 : SpiffeID), encodeSpiffe sid1 = encodeSpiffe sid2 → sid1 = sid2)

end Autoprize
