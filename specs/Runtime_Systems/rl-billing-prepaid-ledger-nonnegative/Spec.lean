namespace Autoprize

inductive BillingOp where
  | topup (n : Nat)
  | debit (c : Nat)
  | refund (r : Nat)

structure BillingState where
  balance       : Nat
  totalTopups   : Nat
  totalDebited  : Nat
  totalRefunded : Nat

def stepBilling (s : BillingState) : BillingOp -> BillingState
  | .topup n =>
      { s with balance := s.balance + n, totalTopups := s.totalTopups + n }
  | .debit c =>
      if c ≤ s.balance then
        { s with balance := s.balance - c, totalDebited := s.totalDebited + c }
      else s
  | .refund r =>
      if s.totalRefunded + r ≤ s.totalDebited then
        { s with balance := s.balance + r, totalRefunded := s.totalRefunded + r }
      else s

def runBilling (init : Nat) (ops : List BillingOp) : BillingState :=
  ops.foldl stepBilling
    { balance := init, totalTopups := 0, totalDebited := 0, totalRefunded := 0 }

def Statement : Prop :=
  ∀ (init : Nat) (ops : List BillingOp),
    let sf := runBilling init ops
    sf.balance + sf.totalDebited = init + sf.totalTopups + sf.totalRefunded ∧
    sf.totalRefunded ≤ sf.totalDebited

end Autoprize
