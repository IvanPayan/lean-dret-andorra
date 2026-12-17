import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 11 de novembre del 2020, regulador del procediment d’actuació immediata en casos d’evidència o sospita fonamentada d’abús, agressió sexual o maltractament físic agut contra infants i adolescents i el Protocol (PAI) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20201111A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩]
  citas := []

/-- Reglament, del 11 de novembre del 2020, regulador del procediment d’actuació immediata en casos d’evidència o sospita fonamentada d’abús, agressió sexual o maltractament físic agut contra infants i adolescents i el Protocol (PAI)

0 remisiones internas, 0 no resuelven. -/
theorem «R20201111A».remisiones : bienFormada «R20201111A» = true ∧ fallos «R20201111A» = [] := by
  decide +kernel

end AdLaw.Normas
