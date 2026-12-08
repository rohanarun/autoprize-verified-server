namespace Autoprize

structure SstFile where
  lo : Nat
  hi : Nat

def ValidRanges : List SstFile → Prop
  | [] => True
  | [f] => f.lo ≤ f.hi
  | a :: b :: rest => a.lo ≤ a.hi ∧ a.hi < b.lo ∧ ValidRanges (b :: rest)

structure Manifest where
  version : Nat
  files : List SstFile

def mergeAdjacent : Nat → List SstFile → List SstFile
  | 0, a :: b :: rest => ⟨a.lo, b.hi⟩ :: rest
  | n + 1, a :: rest => a :: mergeAdjacent n rest
  | _, xs => xs

inductive ManifestStep : Manifest → Manifest → Prop
  | appendRight (m : Manifest) (f : SstFile)
      (hValid : f.lo ≤ f.hi)
      (hAfter : ∀ g, g ∈ m.files → g.hi < f.lo) :
      ManifestStep m ⟨m.version + 1, m.files ++ [f]⟩
  | compactPair (m : Manifest) (idx : Nat) :
      ManifestStep m ⟨m.version + 1, mergeAdjacent idx m.files⟩

inductive ManifestReach : Manifest → Manifest → Prop
  | refl (m : Manifest) : ManifestReach m m
  | step {m1 m2 m3 : Manifest} : ManifestReach m1 m2 → ManifestStep m2 m3 → ManifestReach m1 m3

def Statement : Prop :=
  ∀ m : Manifest,
    ManifestReach ⟨0, []⟩ m →
    ValidRanges m.files ∧ m.files.length ≤ m.version

end Autoprize