namespace Autoprize

structure ReplayWin where
  initialized : Bool
  maxSeq : Nat
  seen : List Nat

def canAccept (W : Nat) (w : ReplayWin) (seq : Nat) : Bool :=
  if !w.initialized then true
  else if seq > w.maxSeq then true
  else (w.maxSeq < seq + W) && !(w.seen.contains seq)

def updateWin (W : Nat) (w : ReplayWin) (seq : Nat) : ReplayWin :=
  if !w.initialized then
    { initialized := true, maxSeq := seq, seen := [seq] }
  else if seq > w.maxSeq then
    { initialized := true, maxSeq := seq, seen := seq :: w.seen.filter (fun s => seq < s + W) }
  else
    { initialized := true, maxSeq := w.maxSeq, seen := seq :: w.seen }

inductive WinReach (W : Nat) : ReplayWin → Prop where
  | init : WinReach W { initialized := false, maxSeq := 0, seen := [] }
  | accept {w : ReplayWin} (seq : Nat) :
      WinReach W w → canAccept W w seq = true → WinReach W (updateWin W w seq)

def Statement : Prop :=
  ∀ (W : Nat) (w : ReplayWin),
    0 < W →
    WinReach W w →
    ∀ s ∈ w.seen, s ≤ w.maxSeq ∧ w.maxSeq < s + W

end Autoprize