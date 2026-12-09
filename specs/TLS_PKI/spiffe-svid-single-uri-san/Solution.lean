-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #755)

import Spec
open Autoprize

theorem svid_and_left {a b : Bool} (h : (a && b) = true) : a = true := by
  revert h; cases a <;> cases b <;> decide

theorem svid_and_right {a b : Bool} (h : (a && b) = true) : b = true := by
  revert h; cases a <;> cases b <;> decide

theorem svid_not_true_eq {b : Bool} (h : (!b) = true) : b = false := by
  revert h; cases b <;> decide

theorem svid_beq_one {n : Nat} (h : (n == 1) = true) : n = 1 := by
  first
  | exact beq_iff_eq.mp h
  | exact Nat.eq_of_beq_eq_true h
  | simpa using h

theorem svid_length_one_singleton (l : List String) (h : l.length = 1) : ∃ u, l = [u] := by
  cases l with
  | nil =>
    simp only [List.length_nil] at h
    omega
  | cons u t =>
    cases t with
    | nil => exact ⟨u, rfl⟩
    | cons v w =>
      simp only [List.length_cons] at h
      omega

theorem svid_valid_implies (c : X509SVID) (h : validX509SVID c = true) :
    (∃ u, c.uriSANs = [u]) ∧ c.isCA = false ∧ c.keyCertSign = false ∧ c.crlSign = false := by
  unfold validX509SVID at h
  have a1 := svid_and_left h
  have a2 := svid_and_left a1
  have a3 := svid_and_left a2
  have hcrl := svid_not_true_eq (svid_and_right a1)
  have hkcs := svid_not_true_eq (svid_and_right a2)
  have hca := svid_not_true_eq (svid_and_right a3)
  have hlen := svid_beq_one (svid_and_left a3)
  exact ⟨svid_length_one_singleton _ hlen, hca, hkcs, hcrl⟩

theorem svid_len_ne (l : List String) (u1 u2 : String) :
    ((u1 :: u2 :: l).length == 1) = false := by
  cases hb : ((u1 :: u2 :: l).length == 1) with
  | false => rfl
  | true =>
    have h2 := beq_iff_eq.mp hb
    simp only [List.length_cons] at h2
    omega

theorem svid_two_uris_fail (c : X509SVID) (u1 u2 : String) :
    validX509SVID { c with uriSANs := u1 :: u2 :: c.uriSANs } = false := by
  have h := svid_len_ne c.uriSANs u1 u2
  first
  | simp only [validX509SVID, h, Bool.false_and]
  | simp [validX509SVID, h]
  | (unfold validX509SVID; simp [h])

theorem svid_ca_fails (c : X509SVID) :
    validX509SVID { c with isCA := true } = false := by
  first
  | simp [validX509SVID]
  | (cases c; simp [validX509SVID])
  | (unfold validX509SVID; simp)

theorem solution : Statement :=
  ⟨svid_valid_implies, svid_two_uris_fail, svid_ca_fails⟩
