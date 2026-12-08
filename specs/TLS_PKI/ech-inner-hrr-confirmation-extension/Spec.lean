namespace Autoprize

structure HrrMsg where
  random : List UInt8
  echConfExt : Option (List UInt8)

def attachHrrEchConf (hrr : HrrMsg) (conf : List UInt8) : HrrMsg :=
  { random := hrr.random, echConfExt := some conf }

def Statement : Prop :=
  ∀ (hrr : HrrMsg) (conf : List UInt8),
    conf.length = 8 →
    let hrr' := attachHrrEchConf hrr conf
    hrr'.random = hrr.random ∧
    hrr'.echConfExt = some conf

end Autoprize