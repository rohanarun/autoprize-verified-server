namespace Autoprize

structure JwtTime where
  nbf : Nat
  exp : Nat
  deriving DecidableEq, Repr

def jwtTimeValid (now skew : Nat) (t : JwtTime) : Bool :=
  decide (t.nbf ≤ now + skew ∧ now < t.exp + skew)

def Statement : Prop :=
  (∀ (now skew : Nat) (t : JwtTime), t.exp + skew ≤ now → jwtTimeValid now skew t = false) ∧
  (∀ (now skew : Nat) (t : JwtTime), now + skew < t.nbf → jwtTimeValid now skew t = false) ∧
  (∀ (now s1 s2 : Nat) (t : JwtTime), s1 ≤ s2 → jwtTimeValid now s1 t = true → jwtTimeValid now s2 t = true)

end Autoprize