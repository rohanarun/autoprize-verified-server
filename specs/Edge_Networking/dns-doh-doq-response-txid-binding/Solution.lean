-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1054)

import Spec

namespace Autoprize

theorem nodup_of_nodup_map {l : List DnsQuery} (h : (l.map DnsQuery.txId).Nodup) : l.Nodup := by
  induction l with
  | nil => trivial
  | cons x xs ih =>
    rw [List.map_cons, List.nodup_cons] at h
    obtain ⟨hx, hxs⟩ := h
    rw [List.nodup_cons]
    refine ⟨?_, ih hxs⟩
    intro hmem
    exact hx (by rw [List.mem_map]; exact ⟨x, hmem, rfl⟩)

theorem nodup_map_eq {l : List DnsQuery} (h : (l.map DnsQuery.txId).Nodup)
    {a b : DnsQuery} (ha : a ∈ l) (hb : b ∈ l) (he : a.txId = b.txId) : a = b := by
  induction l with
  | nil => exact absurd ha List.not_mem_nil
  | cons x xs ih =>
    rw [List.map_cons, List.nodup_cons] at h
    obtain ⟨hx, hxs⟩ := h
    rcases List.mem_cons.mp ha with hea | ha
    · rw [hea] at he ⊢
      rcases List.mem_cons.mp hb with heb | hb
      · rw [heb]
      · exact absurd (show DnsQuery.txId x ∈ xs.map DnsQuery.txId from by
          rw [List.mem_map]; exact ⟨b, hb, he.symm⟩) hx
    · rcases List.mem_cons.mp hb with heb | hb
      · rw [heb] at he ⊢
        exact absurd (show DnsQuery.txId x ∈ xs.map DnsQuery.txId from by
          rw [List.mem_map]; exact ⟨a, ha, he⟩) hx
      · exact ih hxs ha hb

theorem not_mem_erase_self (q : DnsQuery) (l : List DnsQuery) (h : l.Nodup) :
    q ∉ l.erase q := by
  induction l with
  | nil => exact List.not_mem_nil
  | cons x xs ih =>
    rw [List.nodup_cons] at h
    obtain ⟨hx, hxs⟩ := h
    by_cases hb : (x == q) = true
    · have hxq : x = q := by rwa [beq_iff_eq] at hb
      rw [hxq] at hx ⊢
      rw [List.erase_cons_head]
      exact hx
    · rw [List.erase_cons_tail hb]
      intro hmem
      rcases List.mem_cons.mp hmem with he | hmem
      · exact hb (by rw [he]; exact beq_self_eq_true (α := DnsQuery) x)
      · exact ih hxs hmem

def DnsInv (s : ResolverState) : Prop :=
  (∀ q ∈ s.pending, q.txId < s.nextTx) ∧
  (∀ q ∈ s.cached, q.txId < s.nextTx) ∧
  (s.pending.map DnsQuery.txId).Nodup ∧
  (s.cached.map DnsQuery.txId).Nodup ∧
  (∀ q1 ∈ s.pending, ∀ q2 ∈ s.cached, q1.txId ≠ q2.txId)

theorem dns_step (s s' : ResolverState) (h : Step s s') (hi : DnsInv s) : DnsInv s' := by
  obtain ⟨hb1, hb2, hn1, hn2, hd⟩ := hi
  cases h with
  | sendQuery qn qt =>
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · intro q hq
      rw [List.mem_cons] at hq
      rcases hq with he | hq
      · rw [he]
        show s.nextTx < s.nextTx + 1
        omega
      · have hh := hb1 q hq
        show q.txId < s.nextTx + 1
        omega
    · intro q hq
      have hh := hb2 q hq
      show q.txId < s.nextTx + 1
      omega
    · show (s.nextTx :: s.pending.map DnsQuery.txId).Nodup
      rw [List.nodup_cons]
      refine ⟨?_, hn1⟩
      intro hmem
      rw [List.mem_map] at hmem
      obtain ⟨r, hr, he⟩ := hmem
      exact (Nat.ne_of_lt (hb1 r hr)) he
    · show (s.cached.map DnsQuery.txId).Nodup
      exact hn2
    · intro q1 hq1 q2 hq2
      rw [List.mem_cons] at hq1
      rcases hq1 with he | hq1
      · rw [he]
        show s.nextTx ≠ q2.txId
        exact Nat.ne_of_gt (hb2 q2 hq2)
      · exact hd q1 hq1 q2 hq2
  | recvResp q hq =>
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · intro r hr
      have hr' : r ∈ s.pending := List.erase_subset hr
      show r.txId < s.nextTx
      exact hb1 r hr'
    · intro r hr
      rw [List.mem_cons] at hr
      rcases hr with he | hr
      · rw [he]
        show q.txId < s.nextTx
        exact hb1 q hq
      · show r.txId < s.nextTx
        exact hb2 r hr
    · show ((s.pending.erase q).map DnsQuery.txId).Nodup
      exact (List.erase_sublist.map DnsQuery.txId).nodup hn1
    · show ((q :: s.cached).map DnsQuery.txId).Nodup
      rw [List.map_cons, List.nodup_cons]
      refine ⟨?_, hn2⟩
      intro hmem
      rw [List.mem_map] at hmem
      obtain ⟨c, hc, he⟩ := hmem
      exact (hd q hq c hc) he.symm
    · intro q1 hq1 q2 hq2
      have hq1' : q1 ∈ s.pending := List.erase_subset hq1
      rw [List.mem_cons] at hq2
      rcases hq2 with he | hq2
      · rw [he]
        show q1.txId ≠ q.txId
        intro heq
        have hqq : q1 = q := nodup_map_eq hn1 hq1' hq heq
        rw [hqq] at hq1
        exact not_mem_erase_self q s.pending (nodup_of_nodup_map hn1) hq1
      · exact hd q1 hq1' q2 hq2

theorem dns_fold (s : ResolverState) (h : Reachable s) : DnsInv s := by
  induction h with
  | base =>
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · intro q hq
      exact absurd hq List.not_mem_nil
    · intro q hq
      exact absurd hq List.not_mem_nil
    · trivial
    · trivial
    · intro q1 hq1 q2 hq2
      exact absurd hq1 List.not_mem_nil
  | step hs hr ih => exact dns_step _ _ hr ih

end Autoprize

theorem solution : Autoprize.Statement := by
  intro s h
  exact Autoprize.dns_fold s h
