namespace Autoprize

structure SlottedPage where
  pageSize : Nat
  headerBytes : Nat
  slotDirBytes : Nat
  freeBytes : Nat
  liveBytes : Nat
  deadBytes : Nat

def PageInv (p : SlottedPage) : Prop :=
  p.headerBytes + p.slotDirBytes + p.freeBytes + p.liveBytes + p.deadBytes = p.pageSize

inductive PageStep : SlottedPage → SlottedPage → Prop
  | insertTuple (p : SlottedPage) (slotSz tupleSz : Nat)
      (hFit : slotSz + tupleSz ≤ p.freeBytes) :
      PageStep p
        ⟨p.pageSize, p.headerBytes, p.slotDirBytes + slotSz,
         p.freeBytes - (slotSz + tupleSz), p.liveBytes + tupleSz, p.deadBytes⟩
  | deleteTuple (p : SlottedPage) (tupleSz : Nat)
      (hLive : tupleSz ≤ p.liveBytes) :
      PageStep p
        ⟨p.pageSize, p.headerBytes, p.slotDirBytes,
         p.freeBytes, p.liveBytes - tupleSz, p.deadBytes + tupleSz⟩
  | compactPage (p : SlottedPage) :
      PageStep p
        ⟨p.pageSize, p.headerBytes, p.slotDirBytes,
         p.freeBytes + p.deadBytes, p.liveBytes, 0⟩

inductive PageReach : SlottedPage → SlottedPage → Prop
  | refl (p : SlottedPage) : PageReach p p
  | step {p1 p2 p3 : SlottedPage} : PageReach p1 p2 → PageStep p2 p3 → PageReach p1 p3

def Statement : Prop :=
  ∀ (p0 p : SlottedPage),
    PageInv p0 →
    PageReach p0 p →
    PageInv p

end Autoprize