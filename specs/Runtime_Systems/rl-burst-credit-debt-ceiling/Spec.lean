namespace Autoprize

inductive CreditOp where
  | consume (c : Nat)
  | refill (r : Nat)

structure CreditState where
  maxDebt       : Nat
  credits       : Nat
  debt          : Nat
  totalConsumed : Nat
  totalRefilled : Nat

def stepCredit (s : CreditState) : CreditOp -> CreditState
  | .consume c =>
      if c ≤ s.credits then
        { s with credits := s.credits - c, totalConsumed := s.totalConsumed + c }
      else
        let need := c - s.credits
        if s.debt + need ≤ s.maxDebt then
          { s with credits := 0, debt := s.debt + need, totalConsumed := s.totalConsumed + c }
        else
          s
  | .refill r =>
      let pay := Nat.min r s.debt
      let rem := r - pay
      { s with
          debt := s.debt - pay
          credits := s.credits + rem
          totalRefilled := s.totalRefilled + r }

def runCredit (maxDebt : Nat) (ops : List CreditOp) : CreditState :=
  ops.foldl stepCredit
    { maxDebt := maxDebt, credits := 0, debt := 0, totalConsumed := 0, totalRefilled := 0 }

def Statement : Prop :=
  ∀ (maxDebt : Nat) (ops : List CreditOp),
    let sf := runCredit maxDebt ops
    sf.debt ≤ maxDebt ∧ sf.credits + sf.totalConsumed = sf.debt + sf.totalRefilled

end Autoprize
