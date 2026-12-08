namespace Autoprize

structure WgReplay where
  winSize : Nat
  hasAny : Bool
  lastCounter : Nat
  accepted : List Nat
  deriving DecidableEq, Repr

def noDupNat : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ noDupNat xs

inductive WgReplayStep : WgReplay → WgReplay → Prop where
  | acceptFirst (s : WgReplay) (c : Nat) (h : s.hasAny = false) :
      WgReplayStep s { s with hasAny := true, lastCounter := c, accepted := [c] }
  | acceptNewer (s : WgReplay) (c : Nat)
      (hHas : s.hasAny = true)
      (hNew : s.lastCounter < c) :
      WgReplayStep s { s with lastCounter := c, accepted := c :: s.accepted }
  | acceptInWindow (s : WgReplay) (c : Nat)
      (hHas : s.hasAny = true)
      (hLe : c ≤ s.lastCounter)
      (hWin : s.lastCounter < c + s.winSize)
      (hFresh : c ∉ s.accepted) :
      WgReplayStep s { s with accepted := c :: s.accepted }

inductive WgReplayReach : WgReplay → WgReplay → Prop where
  | refl (s : WgReplay) : WgReplayReach s s
  | step {s1 s2 s3 : WgReplay} : WgReplayStep s1 s2 → WgReplayReach s2 s3 → WgReplayReach s1 s3

def Statement : Prop :=
  ∀ (w : Nat) (s : WgReplay),
    0 < w →
    WgReplayReach { winSize := w, hasAny := false, lastCounter := 0, accepted := [] } s →
    noDupNat s.accepted ∧
    (s.hasAny = true → ∀ c : Nat, c ∈ s.accepted → c ≤ s.lastCounter)

end Autoprize