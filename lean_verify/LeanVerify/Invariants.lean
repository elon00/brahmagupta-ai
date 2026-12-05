import LeanVerify.Transitions
namespace LeanVerify
def brahmagupta_aiCurvePrice (supply : Nat) : Nat :=
  brahmagupta_aiInitialPrice + brahmagupta_aiSlope * supply
end LeanVerify
