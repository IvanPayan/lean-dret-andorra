import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglamentació, del 9 de desembre del 2009, de la Llei de regulació del coeficient d’inversions obligatòries (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20091209B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩]
  citas := [
    ⟨3, 4194304000, none, false⟩,
    ⟨1, 6291456000, none, false⟩,
    ⟨2, 8388608000, none, false⟩,
    ⟨0, 10485760000, none, false⟩,
    ⟨4, 16777216000, none, false⟩]

/-- Reglamentació, del 9 de desembre del 2009, de la Llei de regulació del coeficient d’inversions obligatòries

5 remisiones internas, 0 no resuelven. -/
theorem «R20091209B».remisiones : bienFormada «R20091209B» = true ∧ fallos «R20091209B» = [] := by
  decide +kernel

end AdLaw.Normas
