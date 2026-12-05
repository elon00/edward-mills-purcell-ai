import LeanVerify.Transitions
namespace LeanVerify
def edward_mills_purcell_aiCurvePrice (supply : Nat) : Nat :=
  edward_mills_purcell_aiInitialPrice + edward_mills_purcell_aiSlope * supply
end LeanVerify
