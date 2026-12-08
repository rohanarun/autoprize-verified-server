namespace Autoprize

def countVotes (n : Nat) (voteOf : Nat → Option Nat) (cand : Nat) : Nat :=
  (List.range n).countP (fun i => voteOf i == some cand)

def Statement : Prop :=
  ∀ (n c1 c2 : Nat) (voteOf : Nat → Option Nat),
    2 * countVotes n voteOf c1 > n →
    2 * countVotes n voteOf c2 > n →
    c1 = c2

end Autoprize