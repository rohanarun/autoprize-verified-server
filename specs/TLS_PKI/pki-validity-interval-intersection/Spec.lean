namespace Autoprize

structure CertWindow where
  notBefore : Nat
  notAfter : Nat
  deriving DecidableEq, Repr

def validAt (t : Nat) (w : CertWindow) : Prop :=
  w.notBefore <= t ∧ t <= w.notAfter

def chainNotBefore (c : CertWindow) (cs : List CertWindow) : Nat :=
  cs.foldl (fun acc x => Nat.max acc x.notBefore) c.notBefore

def chainNotAfter (c : CertWindow) (cs : List CertWindow) : Nat :=
  cs.foldl (fun acc x => Nat.min acc x.notAfter) c.notAfter

def Statement : Prop :=
  ∀ (c : CertWindow) (cs : List CertWindow) (t : Nat),
    (∀ w, w ∈ c :: cs → validAt t w) ↔
      (chainNotBefore c cs <= t ∧ t <= chainNotAfter c cs)

end Autoprize
