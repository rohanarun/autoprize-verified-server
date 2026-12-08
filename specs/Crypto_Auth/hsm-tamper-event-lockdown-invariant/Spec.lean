namespace Autoprize

structure HsmDevice where
  tampered : Bool
  volatileSlots : List Nat
  cryptoOps : Nat

inductive DeviceStep : HsmDevice → HsmDevice → Prop where
  | loadKey (d : HsmDevice) (kid : Nat) (h : d.tampered = false) :
      DeviceStep d { tampered := false, volatileSlots := kid :: d.volatileSlots, cryptoOps := d.cryptoOps }
  | cryptoOp (d : HsmDevice) (h : d.tampered = false) :
      DeviceStep d { tampered := false, volatileSlots := d.volatileSlots, cryptoOps := d.cryptoOps + 1 }
  | tamper (d : HsmDevice) :
      DeviceStep d { tampered := true, volatileSlots := [], cryptoOps := d.cryptoOps }

inductive DeviceReach (init : HsmDevice) : HsmDevice → Prop where
  | start : DeviceReach init init
  | step {d1 d2} : DeviceReach init d1 → DeviceStep d1 d2 → DeviceReach init d2

def Statement : Prop :=
  ∀ (d0 d1 d2 : HsmDevice),
    d1 = { tampered := true, volatileSlots := [], cryptoOps := d0.cryptoOps } →
    DeviceReach d1 d2 →
    d2.tampered = true ∧ d2.volatileSlots = [] ∧ d2.cryptoOps = d0.cryptoOps

end Autoprize