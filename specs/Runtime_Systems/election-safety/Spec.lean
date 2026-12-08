namespace Autoprize

/-! Leader election as in Raft: in each term every server casts at most one vote, and a candidate that collects
votes from a strict majority of the `n` servers becomes leader of that term. -/

/-- A cast vote: in `term`, server `voter` voted for server `candidate`. -/
structure Vote (n : Nat) where
  term : Nat
  voter : Fin n
  candidate : Fin n

/-- The log of every vote cast so far, built one vote at a time.  A vote is only cast if that server has not
already voted in that term (each server keeps its vote durably on disk). -/
inductive Reachable (n : Nat) : List (Vote n) → Prop where
  | init : Reachable n []
  | vote (votes : List (Vote n)) (v : Vote n) :
      Reachable n votes →
      (∀ w ∈ votes, w.term = v.term → w.voter ≠ v.voter) →
      Reachable n (v :: votes)

/-- The servers that voted for `c` in term `t`. -/
def votersFor {n : Nat} (votes : List (Vote n)) (t : Nat) (c : Fin n) : List (Fin n) :=
  (votes.filter (fun v => v.term == t && v.candidate == c)).map (·.voter)

/-- `c` is leader of term `t`: a strict majority of the n servers voted for it. -/
def IsLeader {n : Nat} (votes : List (Vote n)) (t : Nat) (c : Fin n) : Prop :=
  2 * (votersFor votes t c).length > n

/-- Election safety: in every reachable state there is at most one leader per term. -/
def Statement : Prop :=
  ∀ (n : Nat) (votes : List (Vote n)), Reachable n votes →
    ∀ (t : Nat) (c₁ c₂ : Fin n), IsLeader votes t c₁ → IsLeader votes t c₂ → c₁ = c₂

end Autoprize
