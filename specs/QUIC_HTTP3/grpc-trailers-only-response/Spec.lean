namespace Autoprize

inductive GrpcRespFrame where
  | initHeaders
  | dataMsg
  | trailersOnly
  | trailingHeaders
  deriving DecidableEq, Repr

def validDataThenTrailers : List GrpcRespFrame → Bool
  | [GrpcRespFrame.trailingHeaders] => true
  | GrpcRespFrame.dataMsg :: rest => validDataThenTrailers rest
  | _ => false

def validGrpcResp : List GrpcRespFrame → Bool
  | [GrpcRespFrame.trailersOnly] => true
  | GrpcRespFrame.initHeaders :: rest => validDataThenTrailers rest
  | _ => false

def Statement : Prop :=
  (∀ fs : List GrpcRespFrame, validGrpcResp fs = true → fs ≠ []) ∧
  (∀ n : Nat, validGrpcResp (GrpcRespFrame.initHeaders :: List.replicate n GrpcRespFrame.dataMsg ++ [GrpcRespFrame.trailingHeaders]) = true) ∧
  (∀ f : GrpcRespFrame, ∀ fs : List GrpcRespFrame, validGrpcResp (GrpcRespFrame.trailersOnly :: f :: fs) = false)

end Autoprize
