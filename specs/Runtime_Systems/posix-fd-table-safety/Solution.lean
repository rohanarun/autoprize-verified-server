-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #159)

import Spec
open Autoprize

theorem fd_inv (maxFds : Nat) (s : State) (h : Reachable maxFds s) :
    (∀ fd inode, s.table fd = some inode → fd < maxFds) ∧
    (∀ fd inode, (fd, inode) ∈ s.reads → fd < maxFds) := by
  induction h with
  | init =>
    constructor
    · intro fd inode h
      simp [initState] at h
    · intro fd inode h
      simp [initState] at h
  | @step s s' _ hs ih =>
    obtain ⟨h1, h2⟩ := ih
    cases hs with
    | openFd fd0 ino hB hF =>
      refine ⟨?_, fun fd inode h => h2 fd inode h⟩
      intro fd inode h
      have h' : (if fd = fd0 then some ino else s.table fd) = some inode := h
      by_cases e : fd = fd0
      · subst e; exact hB
      · simp [e] at h'; exact h1 _ _ h'
    | dupFd src dst ino hB hS =>
      refine ⟨?_, fun fd inode h => h2 fd inode h⟩
      intro fd inode h
      have h' : (if fd = dst then some ino else s.table fd) = some inode := h
      by_cases e : fd = dst
      · subst e; exact hB
      · simp [e] at h'; exact h1 _ _ h'
    | closeFd fd0 =>
      refine ⟨?_, fun fd inode h => h2 fd inode h⟩
      intro fd inode h
      have h' : (if fd = fd0 then none else s.table fd) = some inode := h
      by_cases e : fd = fd0
      · simp [e] at h'
      · simp [e] at h'; exact h1 _ _ h'
    | readFd fd0 ino hO =>
      refine ⟨fun fd inode h => h1 fd inode h, ?_⟩
      intro fd inode h
      have h' : (fd, inode) ∈ (fd0, ino) :: s.reads := h
      rcases List.mem_cons.mp h' with e | e
      · cases e; exact h1 _ _ hO
      · exact h2 _ _ e

theorem solution : Statement := by
  intro maxFds s h
  exact fd_inv maxFds s h
