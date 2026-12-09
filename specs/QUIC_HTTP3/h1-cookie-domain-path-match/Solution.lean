-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #799)

import Spec
open Autoprize

theorem listPrefix_refl (d : List String) : listPrefix d d = true := by
  induction d with
  | nil => simp [listPrefix]
  | cons x xs ih =>
    first
    | simp [listPrefix, ih]
    | grind [listPrefix]

theorem domain_refl (d : List String) :
    cookieDomainMatch false d d = true ∧ cookieDomainMatch true d d = true := by
  refine ⟨?_, ?_⟩
  · first
    | simp [cookieDomainMatch, listPrefix_refl]
    | grind [cookieDomainMatch, listPrefix_refl]
  · first
    | simp [cookieDomainMatch]
    | grind [cookieDomainMatch]

theorem domain_sub (sub : String) :
    cookieDomainMatch false ["com", "example"] ["com", "example", sub] = true := by
  first
  | simp [cookieDomainMatch, listPrefix]
  | grind [cookieDomainMatch, listPrefix]

theorem domain_sibling :
    cookieDomainMatch false ["com", "example"] ["com", "notexample"] = false := by
  first
  | decide
  | rfl
  | simp [cookieDomainMatch, listPrefix]
  | grind [cookieDomainMatch, listPrefix]

theorem path_child : cookiePathMatch ["app"] ["app", "x"] = true := by
  first
  | decide
  | rfl
  | simp [cookiePathMatch, listPrefix]
  | grind [cookiePathMatch, listPrefix]

theorem path_sibling : cookiePathMatch ["app"] ["apple"] = false := by
  first
  | decide
  | rfl
  | simp [cookiePathMatch, listPrefix]
  | grind [cookiePathMatch, listPrefix]

theorem solution : Statement :=
  ⟨domain_refl, domain_sub, domain_sibling, path_child, path_sibling⟩
