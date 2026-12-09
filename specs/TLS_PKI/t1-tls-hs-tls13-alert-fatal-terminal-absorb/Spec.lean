namespace Autoprize

def PTls13AlertFatal1Step (st : Nat) : Nat := if st < 5 then st + 1 else 5

def PTls13AlertFatal1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13AlertFatal1Run n (PTls13AlertFatal1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13AlertFatal1Run n 5 = 5

end Autoprize
