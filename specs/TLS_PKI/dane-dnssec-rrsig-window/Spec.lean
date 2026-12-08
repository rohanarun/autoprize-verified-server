namespace Autoprize

structure RRSIGWin where
  inception : Nat
  expiration : Nat
  deriving DecidableEq, Repr

def rrsigValid (t : Nat) (w : RRSIGWin) : Bool :=
  decide (w.inception <= t) && decide (t <= w.expiration)

def chainRRSIGValid (t : Nat) (ws : List RRSIGWin) : Bool :=
  ws.all (rrsigValid t)

def maxInc (w : RRSIGWin) (ws : List RRSIGWin) : Nat :=
  ws.foldl (fun acc x => Nat.max acc x.inception) w.inception

def minExp (w : RRSIGWin) (ws : List RRSIGWin) : Nat :=
  ws.foldl (fun acc x => Nat.min acc x.expiration) w.expiration

def Statement : Prop :=
  ∀ (w : RRSIGWin) (ws : List RRSIGWin) (t : Nat),
    chainRRSIGValid t (w :: ws) = true ↔ (maxInc w ws <= t ∧ t <= minExp w ws)

end Autoprize
