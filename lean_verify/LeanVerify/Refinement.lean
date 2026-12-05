import LeanVerify.Correctness
namespace LeanVerify
def herbert_boyer_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (herbert_boyer_aiDisburse herbert_boyer_aiInitReserve 7 200).isSome = true := by decide
example : herbert_boyer_aiDisburse herbert_boyer_aiInitReserve 9 200 = none := by decide
example : herbert_boyer_aiDisburse herbert_boyer_aiInitReserve 7 600 = none := by decide
end LeanVerify
