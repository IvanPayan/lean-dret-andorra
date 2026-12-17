import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 26 d’agost del 2015, de gestió de l’impost sobre activitats de joc d’atzar (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20150826A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩]
  citas := []

/-- Reglament, del 26 d’agost del 2015, de gestió de l’impost sobre activitats de joc d’atzar

0 remisiones internas, 0 no resuelven. -/
theorem «R20150826A».remisiones : bienFormada «R20150826A» = true ∧ fallos «R20150826A» = [] := by
  decide +kernel

end AdLaw.Normas
