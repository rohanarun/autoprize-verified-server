namespace Autoprize

def httpToGrpcStatus (httpCode : Nat) : Nat :=
  if httpCode = 400 then 13
  else if httpCode = 401 then 16
  else if httpCode = 403 then 7
  else if httpCode = 404 then 12
  else if httpCode = 429 || httpCode = 502 || httpCode = 503 || httpCode = 504 then 14
  else 2

def Statement : Prop :=
  (∀ code : Nat, httpToGrpcStatus code ≠ 0 ∧ httpToGrpcStatus code <= 16) ∧
  (httpToGrpcStatus 429 = 14 ∧ httpToGrpcStatus 502 = 14 ∧ httpToGrpcStatus 503 = 14 ∧ httpToGrpcStatus 504 = 14)

end Autoprize
