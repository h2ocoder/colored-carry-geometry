import ColoredCarry
import Lean.Util.CollectAxioms

/- Run with lake env lean Audit.lean after lake build. Scan by defining
module so private declarations also enter the audit. -/

open Lean in
run_cmd do
  let env ← getEnv
  let allowed := #[`propext, `Classical.choice, `Quot.sound]
  let mut counts : NameMap Nat := {}
  let mut total : Nat := 0
  for (name, _) in env.constants do
    let some idx := env.getModuleIdxFor? name | continue
    let mod := env.header.moduleNames[idx.toNat]!
    unless (`ColoredCarry).isPrefixOf mod do continue
    let deps ← collectAxioms name
    for dep in deps do
      unless allowed.contains dep do
        throwError "{name} depends on unexpected axiom {dep}"
    counts := counts.insert mod ((counts.find? mod).getD 0 + 1)
    total := total + 1
  if total == 0 then throwError "No project declarations were found"
  for (mod, n) in counts do
    logInfo m!"{mod} checked {n} declarations"
  logInfo m!"Checked {total} declarations against {allowed}"
