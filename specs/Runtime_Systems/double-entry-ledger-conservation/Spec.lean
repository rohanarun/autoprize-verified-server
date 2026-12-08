namespace Autoprize

def sumFin : (n : Nat) -> (Fin n -> Nat) -> Nat
  | 0, _ => 0
  | n + 1, f => f ⟨n, Nat.lt_succ_self n⟩ + sumFin n (fun i => f ⟨i.1, Nat.lt_succ_of_lt i.2⟩)

inductive Step (n : Nat) : (Fin n -> Nat) -> (Fin n -> Nat) -> Prop where
  | transfer (bal : Fin n -> Nat) (src dst : Fin n) (amt : Nat)
      (hNeq : src ≠ dst)
      (hEnough : amt ≤ bal src) :
      Step n bal (fun i => if i = src then bal src - amt else if i = dst then bal dst + amt else bal i)

inductive Reachable (n : Nat) (initBal : Fin n -> Nat) : (Fin n -> Nat) -> Prop where
  | init : Reachable n initBal initBal
  | step {a b : Fin n -> Nat} : Reachable n initBal a -> Step n a b -> Reachable n initBal b

def Statement : Prop :=
  ∀ (n : Nat) (initBal bal : Fin n -> Nat),
    Reachable n initBal bal ->
    sumFin n bal = sumFin n initBal

end Autoprize
