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

def Statement : Prop :=
  ∀ (W seq : Nat) (w : ReplayWin),
    0 < W →
    (canAccept W w seq = true → canAccept W (updateWin W w seq) seq = false) ∧
    (w.initialized = true → seq + W ≤ w.maxSeq → canAccept W w seq = false)

end Autoprize