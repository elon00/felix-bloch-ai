import LeanVerify.Transitions
namespace LeanVerify
def felix_bloch_aiCurvePrice (supply : Nat) : Nat :=
  felix_bloch_aiInitialPrice + felix_bloch_aiSlope * supply
end LeanVerify
