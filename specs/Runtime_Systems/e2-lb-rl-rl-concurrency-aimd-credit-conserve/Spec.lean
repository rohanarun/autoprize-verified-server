namespace Autoprize

structure PRlConcurrencyAimd0Flow where
  sent : Nat
  rem : Nat

def PRlConcurrencyAimd0Send (f : PRlConcurrencyAimd0Flow) (n : Nat) : PRlConcurrencyAimd0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlConcurrencyAimd0Flow, ∀ n : Nat,
    (PRlConcurrencyAimd0Send f n).sent + (PRlConcurrencyAimd0Send f n).rem = f.sent + f.rem

end Autoprize
