-- Grounded in davinci-noble-gas-sniff (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def davinci_noble_gas_sniffUnitCostWei : Nat := 100000
def davinci_noble_gas_sniffMaxCap : Nat := 10000
def davinci_noble_gas_sniffDecimals : Nat := 18
inductive DavinciNobleGasSniffErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
