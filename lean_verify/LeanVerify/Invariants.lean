import LeanVerify.Transitions
namespace LeanVerify
def severo_ochoa_aiCurvePrice (supply : Nat) : Nat :=
  severo_ochoa_aiInitialPrice + severo_ochoa_aiSlope * supply
end LeanVerify
