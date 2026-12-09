-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1103)

import Spec

namespace Autoprize

theorem stepMesh_nil (h : MeshHop) : stepMesh [] h = [] := by
  by_cases hm : h.mtlsOk = true <;> simp [stepMesh, hm]

theorem fold_nil : ∀ (l : List MeshHop), l.foldl stepMesh [] = []
  | [] => rfl
  | hd :: tl => by
      simp only [List.foldl_cons, stepMesh_nil]
      exact fold_nil tl

theorem runMesh_inv : ∀ (l : List MeshHop) (acc : List Nat),
    (∀ s, s ∈ l.foldl stepMesh acc → s ∈ acc) ∧
    (∀ h, h ∈ l → h.mtlsOk = false → l.foldl stepMesh acc = [])
  | [], acc => ⟨by intro s hs; exact hs, by intro h hh; simp at hh⟩
  | hd :: tl, acc => by
      have ih := runMesh_inv tl (stepMesh acc hd)
      refine ⟨?_, ?_⟩
      · intro s hs
        have h1 : s ∈ stepMesh acc hd := ih.1 s (by simpa [List.foldl_cons] using hs)
        by_cases hm : hd.mtlsOk = true
        · have hstep : stepMesh acc hd = acc.filter (fun x => hd.allowedScopes.contains x) := by
            simp [stepMesh, hm]
          rw [hstep] at h1
          exact (List.mem_filter.mp h1).1
        · have hnil : stepMesh acc hd = [] := by simp [stepMesh, hm]
          rw [hnil] at h1
          simp at h1
      · intro h hh hm
        rcases List.mem_cons.mp hh with heq | hmem
        · rw [heq] at hm
          simp only [List.foldl_cons]
          have hnil : stepMesh acc hd = [] := by simp [stepMesh, hm]
          rw [hnil]
          exact fold_nil tl
        · exact ih.2 h hmem hm

end Autoprize

theorem solution : Autoprize.Statement := by
  intro ingressScopes hops
  have h := Autoprize.runMesh_inv hops ingressScopes
  exact ⟨fun s hs => h.1 s (by simpa [Autoprize.runMesh] using hs),
    fun h2 hm hs => h.2 h2 hm (by simpa [Autoprize.runMesh] using hs)⟩
