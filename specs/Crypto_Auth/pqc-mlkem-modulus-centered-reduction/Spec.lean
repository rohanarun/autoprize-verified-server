namespace Autoprize

def qMlkem : Nat := 3329

def center3329 (x : Nat) : Int :=
  let r := x % qMlkem
  if r ≤ qMlkem / 2 then Int.ofNat r else Int.ofNat r - Int.ofNat qMlkem

def Statement : Prop :=
  ∀ x : Nat,
    (-1664 : Int) ≤ center3329 x ∧
    center3329 x ≤ 1664 ∧
    (∃ k : Int, center3329 x + k * 3329 = Int.ofNat (x % 3329))

end Autoprize