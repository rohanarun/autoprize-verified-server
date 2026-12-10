namespace Autoprize

def PD1CodecProtoPackedLen7FrameHdr (tag len : Nat) : Nat := tag * 65536 + len

def Statement : Prop :=
  ∀ t1 t2 l1 l2 : Nat, l1 < 65536 → l2 < 65536 →
    PD1CodecProtoPackedLen7FrameHdr t1 l1 = PD1CodecProtoPackedLen7FrameHdr t2 l2 → t1 = t2 ∧ l1 = l2

end Autoprize
