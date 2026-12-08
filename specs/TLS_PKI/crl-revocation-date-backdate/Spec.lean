namespace Autoprize

def effectiveCutoff (revDate : Nat) (invDate : Option Nat) : Nat :=
  match invDate with
  | none => revDate
  | some d => Nat.min revDate d

def sigInvalidatedAt (t revDate : Nat) (invDate : Option Nat) : Prop :=
  effectiveCutoff revDate invDate <= t

def Statement : Prop :=
  (∀ (rev : Nat) (inv : Option Nat), effectiveCutoff rev inv <= rev) ∧
  (∀ (t rev d1 d2 : Nat),
    d1 <= d2 → sigInvalidatedAt t rev (some d2) → sigInvalidatedAt t rev (some d1)) ∧
  (∀ (t rev d : Nat),
    sigInvalidatedAt t rev none → sigInvalidatedAt t rev (some d))

end Autoprize
