import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 24 de gener del 2018, regulador de la jornada i l’horari de treball dels membres del Cos de Prevenció i Extinció d’Incendis i Salvaments (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20180124A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [], false, true⟩]
  citas := []

/-- Reglament, del 24 de gener del 2018, regulador de la jornada i l’horari de treball dels membres del Cos de Prevenció i Extinció d’Incendis i Salvaments

0 remisiones internas, 0 no resuelven. -/
theorem «R20180124A».remisiones : bienFormada «R20180124A» = true ∧ fallos «R20180124A» = [] := by
  decide +kernel

end AdLaw.Normas
