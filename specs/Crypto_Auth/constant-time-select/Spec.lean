namespace Autoprize

/-- Full-width bitmask: `0xFFFFFFFF` when `cond = true`, `0` when `cond = false`. -/
def ctMask32 (cond : Bool) : UInt32 :=
  if cond then 0xFFFFFFFF else 0

/-- Constant-time branchless conditional select over `UInt32` (returns `a` if `cond` else `b`). -/
def ctSelect32 (cond : Bool) (a b : UInt32) : UInt32 :=
  ((a ^^^ b) &&& ctMask32 cond) ^^^ b

/-- Constant-time branchless conditional swap over `UInt32` (returns `(b, a)` if `cond` else `(a, b)`). -/
def ctSwap32 (cond : Bool) (a b : UInt32) : UInt32 × UInt32 :=
  let m := (a ^^^ b) &&& ctMask32 cond
  (a ^^^ m, b ^^^ m)

/-- Functional equivalence of branchless constant-time select and conditional swap for all `UInt32` inputs. -/
def Statement : Prop :=
  (∀ (cond : Bool) (a b : UInt32), ctSelect32 cond a b = if cond then a else b) ∧
  (∀ (cond : Bool) (a b : UInt32), ctSwap32 cond a b = if cond then (b, a) else (a, b))

end Autoprize
