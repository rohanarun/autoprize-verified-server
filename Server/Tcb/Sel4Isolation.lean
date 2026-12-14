/-
  Server/Tcb/Sel4Isolation.lean — Tier 5 OS Kernel Protection-Domain Isolation
  Formalizes W^X page-table enforcement and cross-domain write confinement matching
  the seL4 Microkit protection-domain layout in `tcb/sel4/autoprize_server.system`.
  Zero `sorry`, zero `native_decide`, zero custom axioms.
-/

namespace Server.Tcb.Sel4Isolation

structure Pte where
  domain     : Nat
  vpage      : Nat
  pfn        : Nat
  writable   : Bool
  executable : Bool
  deriving DecidableEq, Repr

def ptSafe (pt : List Pte) : Prop :=
  (∀ p ∈ pt, !(p.writable && p.executable) = true) ∧
  (∀ p1 ∈ pt, ∀ p2 ∈ pt, p1.domain ≠ p2.domain → p1.pfn = p2.pfn →
    p1.writable = false ∧ p2.writable = false)

def mapPageSafe (pt : List Pte) (p : Pte) : Option (List Pte) :=
  if p.writable && p.executable then none
  else if pt.any (fun q => q.domain != p.domain && q.pfn == p.pfn && (q.writable || p.writable)) then none
  else some (p :: pt)

theorem mapPageSafe_preserves (pt : List Pte) (p : Pte) (pt' : List Pte)
    (hsafe : ptSafe pt) (hmap : mapPageSafe pt p = some pt') :
    ptSafe pt' := by
  unfold mapPageSafe at hmap
  split at hmap
  · cases hmap
  · next hwx =>
    split at hmap
    · cases hmap
    · next hdisj =>
      cases hmap
      have hwx' : !(p.writable && p.executable) = true := by
        cases hw : p.writable <;> cases he : p.executable <;> simp_all
      have hno : ∀ q ∈ pt, ¬(q.domain != p.domain && q.pfn == p.pfn && (q.writable || p.writable)) = true := by
        intro q hq hbad
        apply hdisj
        exact List.any_eq_true.mpr ⟨q, hq, hbad⟩
      constructor
      · intro x hx
        rcases List.mem_cons.mp hx with rfl | htl
        · exact hwx'
        · exact hsafe.1 x htl
      · intro p1 h1 p2 h2 hdom hpfn
        rcases List.mem_cons.mp h1 with rfl | h1' <;> rcases List.mem_cons.mp h2 with rfl | h2'
        · exact absurd rfl hdom
        · have hne : (p2.domain != p1.domain) = true := bne_iff_ne.mpr hdom.symm
          have heq : (p2.pfn == p1.pfn) = true := beq_iff_eq.mpr hpfn.symm
          have hbad := hno p2 h2'
          cases hw1 : p1.writable <;> cases hw2 : p2.writable <;> simp_all
        · have hne : (p1.domain != p2.domain) = true := bne_iff_ne.mpr hdom
          have heq : (p1.pfn == p2.pfn) = true := beq_iff_eq.mpr hpfn
          have hbad := hno p1 h1'
          cases hw1 : p1.writable <;> cases hw2 : p2.writable <;> simp_all
        · exact hsafe.2 p1 h1' p2 h2' hdom hpfn

end Server.Tcb.Sel4Isolation
