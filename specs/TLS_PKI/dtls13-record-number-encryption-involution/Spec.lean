namespace Autoprize

def xorBytes : List UInt8 → List UInt8 → List UInt8
  | [], _ => []
  | _, [] => []
  | a :: as, b :: bs => (a ^^^ b) :: xorBytes as bs

def Statement : Prop :=
  ∀ mask sn : List UInt8,
    mask.length = sn.length →
    xorBytes mask (xorBytes mask sn) = sn

end Autoprize