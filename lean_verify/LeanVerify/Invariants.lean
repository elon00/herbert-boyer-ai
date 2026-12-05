import LeanVerify.Transitions
namespace LeanVerify
def herbert_boyer_aiCurvePrice (supply : Nat) : Nat :=
  herbert_boyer_aiInitialPrice + herbert_boyer_aiSlope * supply
end LeanVerify
