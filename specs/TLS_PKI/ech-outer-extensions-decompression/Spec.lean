namespace Autoprize

def echExtType : Nat := 0xfe0d

structure ExtEntry where
  extType : Nat
  data : List UInt8
deriving DecidableEq

def findExt (outerExts : List ExtEntry) (t : Nat) : Option ExtEntry :=
  outerExts.find? (fun e => e.extType == t)

def expandOuterRefs (outerExts : List ExtEntry) : List Nat → Option (List ExtEntry)
  | [] => some []
  | t :: ts =>
    if t == echExtType then none
    else
      match findExt outerExts t, expandOuterRefs outerExts ts with
      | some e, some rest => some (e :: rest)
      | _, _ => none

def Statement : Prop :=
  ∀ (outerExts : List ExtEntry) (refs : List Nat) (expanded : List ExtEntry),
    expandOuterRefs outerExts refs = some expanded →
    echExtType ∉ refs ∧
    expanded.length = refs.length ∧
    (∀ e ∈ expanded, e ∈ outerExts)

end Autoprize