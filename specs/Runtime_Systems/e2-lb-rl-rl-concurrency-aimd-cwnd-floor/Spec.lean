namespace Autoprize

def PRlConcurrencyAimd6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 16

def Statement : Prop :=
  ∀ cwnd : Nat, 16 ≤ PRlConcurrencyAimd6OnLoss cwnd

end Autoprize
