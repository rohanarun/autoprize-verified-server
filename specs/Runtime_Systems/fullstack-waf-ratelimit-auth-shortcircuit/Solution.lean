-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1097)

import Spec

namespace Autoprize

def allOk (r : PipeReq) : Bool := r.wafOk && r.rlOk && r.authOk

theorem step_sum (c : PipeCounters) (r : PipeReq) :
    (stepPipe c r).wafBlocked + (stepPipe c r).rlBlocked + (stepPipe c r).authBlocked +
      (stepPipe c r).handled = c.wafBlocked + c.rlBlocked + c.authBlocked + c.handled + 1 := by
  cases h1 : r.wafOk <;> cases h2 : r.rlOk <;> cases h3 : r.authOk <;>
    simp [stepPipe, h1, h2, h3] <;> omega

theorem step_handled (c : PipeCounters) (r : PipeReq) :
    (stepPipe c r).handled = c.handled + (if allOk r = true then 1 else 0) := by
  cases h1 : r.wafOk <;> cases h2 : r.rlOk <;> cases h3 : r.authOk <;>
    simp [stepPipe, allOk, h1, h2, h3]

theorem fold_sum (l : List PipeReq) (c : PipeCounters) :
    (l.foldl stepPipe c).wafBlocked + (l.foldl stepPipe c).rlBlocked +
      (l.foldl stepPipe c).authBlocked + (l.foldl stepPipe c).handled =
      c.wafBlocked + c.rlBlocked + c.authBlocked + c.handled + l.length := by
  induction l generalizing c with
  | nil => simp
  | cons a l ih =>
    rw [List.foldl_cons, ih (stepPipe c a), step_sum]
    simp only [List.length_cons]
    omega

theorem fold_handled (l : List PipeReq) (c : PipeCounters) :
    (l.foldl stepPipe c).handled = c.handled + (l.filter allOk).length := by
  induction l generalizing c with
  | nil => simp
  | cons a l ih =>
    rw [List.foldl_cons, ih (stepPipe c a), step_handled, List.filter_cons]
    by_cases h : allOk a = true
    · rw [if_pos h, if_pos h]
      simp only [List.length_cons]
      omega
    · rw [if_neg h, if_neg h]
      omega

end Autoprize

theorem solution : Autoprize.Statement := by
  intro reqs
  refine ⟨?_, ?_⟩
  · show (Autoprize.runPipe reqs).wafBlocked + (Autoprize.runPipe reqs).rlBlocked +
      (Autoprize.runPipe reqs).authBlocked + (Autoprize.runPipe reqs).handled = reqs.length
    rw [Autoprize.runPipe, Autoprize.fold_sum]
    show 0 + 0 + 0 + 0 + reqs.length = reqs.length
    omega
  · show (Autoprize.runPipe reqs).handled =
      (reqs.filter (fun r => r.wafOk && r.rlOk && r.authOk)).length
    rw [Autoprize.runPipe, Autoprize.fold_handled]
    show 0 + (reqs.filter Autoprize.allOk).length = (reqs.filter Autoprize.allOk).length
    exact Nat.zero_add _
