namespace Autoprize

def quorumSize (n : Nat) (q : Nat → Bool) : Nat :=
  (List.range n).countP q

def Statement : Prop :=
  ∀ (n : Nat) (qr qw : Nat → Bool),
    2 * quorumSize n qr > n →
    2 * quorumSize n qw > n →
    ∃ i, i < n ∧ qr i = true ∧ qw i = true

end Autoprize