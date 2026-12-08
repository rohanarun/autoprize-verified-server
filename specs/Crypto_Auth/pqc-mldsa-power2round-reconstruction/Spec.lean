namespace Autoprize

def power2Round (r : Nat) : Int × Int :=
  let rem := r % 8192
  let r0 : Int := if rem ≤ 4096 then Int.ofNat rem else Int.ofNat rem - 8192
  let r1 : Int := (Int.ofNat r - r0) / 8192
  (r1, r0)

def Statement : Prop :=
  ∀ r : Nat,
    let res := power2Round r
    res.1 * 8192 + res.2 = Int.ofNat r ∧
    (-4096 : Int) < res.2 ∧
    res.2 ≤ 4096

end Autoprize