import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 18 de març del 2026, d’organització i funcionament del Comitè Tècnic d’Organització i Gestió de l’Administració general (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260318E» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩]
  citas := []

/-- Reglament, del 18 de març del 2026, d’organització i funcionament del Comitè Tècnic d’Organització i Gestió de l’Administració general

0 remisiones internas, 0 no resuelven. -/
theorem «R20260318E».remisiones : bienFormada «R20260318E» = true ∧ fallos «R20260318E» = [] := by
  decide +kernel

end AdLaw.Normas
