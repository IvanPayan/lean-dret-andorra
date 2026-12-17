import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament , del 22 de novembre del 2023, de les tarifes i els preus públics dels serveis del Departament de Prevenció i Extinció d’Incendis i Salvaments (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20231122D» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩]
  citas := []

/-- Reglament , del 22 de novembre del 2023, de les tarifes i els preus públics dels serveis del Departament de Prevenció i Extinció d’Incendis i Salvaments

0 remisiones internas, 0 no resuelven. -/
theorem «R20231122D».remisiones : bienFormada «R20231122D» = true ∧ fallos «R20231122D» = [] := by
  decide +kernel

end AdLaw.Normas
