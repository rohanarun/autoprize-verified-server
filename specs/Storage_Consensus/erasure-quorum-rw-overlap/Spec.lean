namespace Autoprize

def countIn (n : Nat) (p : Nat → Bool) : Nat :=
  (List.range n).countP p

def Statement : Prop :=
  ∀ (n r w : Nat) (qr qw : Nat → Bool),
    countIn n qr = r →
    countIn n qw = w →
    r + w > n →
    countIn n (fun i => qr i && qw i) ≥ r + w - n

end Autoprize