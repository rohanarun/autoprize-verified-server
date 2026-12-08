namespace Autoprize

structure TrackedWin where
  initialized : Bool
  maxSeq : Nat
  seen : List Nat
  acceptedLog : List Nat

def canAcceptT (W : Nat) (w : TrackedWin) (seq : Nat) : Bool :=
  if !w.initialized then true
  else if seq > w.maxSeq then true
  else (w.maxSeq < seq + W) && !(w.seen.contains seq)

def updateWinT (W : Nat) (w : TrackedWin) (seq : Nat) : TrackedWin :=
  if !w.initialized then
    { initialized := true, maxSeq := seq, seen := [seq], acceptedLog := [seq] }
  else if seq > w.maxSeq then
    { initialized := true, maxSeq := seq,
      seen := seq :: w.seen.filter (fun s => seq < s + W),
      acceptedLog := seq :: w.acceptedLog }
  else
    { initialized := true, maxSeq := w.maxSeq,
      seen := seq :: w.seen,
      acceptedLog := seq :: w.acceptedLog }

inductive TrackedReach (W : Nat) : TrackedWin → Prop where
  | init : TrackedReach W { initialized := false, maxSeq := 0, seen := [], acceptedLog := [] }
  | accept {w : TrackedWin} (seq : Nat) :
      TrackedReach W w → canAcceptT W w seq = true → TrackedReach W (updateWinT W w seq)

def noDupsProp : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ noDupsProp xs

def Statement : Prop :=
  ∀ (W : Nat) (w : TrackedWin),
    0 < W →
    TrackedReach W w →
    noDupsProp w.acceptedLog

end Autoprize