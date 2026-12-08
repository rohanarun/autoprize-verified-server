namespace Autoprize

def staticSize : Nat := 61

def hpackLookup (staticTbl dynTbl : List Nat) (idx : Nat) : Option Nat :=
  if idx = 0 then none
  else if idx <= staticSize then staticTbl[idx - 1]?
  else dynTbl[idx - staticSize - 1]?

def Statement : Prop :=
  (∀ (st dyn : List Nat), hpackLookup st dyn 0 = none) ∧
  (∀ (st dyn : List Nat) (e idx : Nat),
    1 <= idx → idx <= staticSize → hpackLookup st (e :: dyn) idx = hpackLookup st dyn idx) ∧
  (∀ (st dyn : List Nat) (e : Nat),
    hpackLookup st (e :: dyn) (staticSize + 1) = some e) ∧
  (∀ (st dyn : List Nat) (e idx : Nat),
    staticSize + 1 <= idx → hpackLookup st (e :: dyn) (idx + 1) = hpackLookup st dyn idx)

end Autoprize
