import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 22 de desembre del 2016, relatiu a l’adopció de les Normes internacionals de comptabilitat del sector públic amb el caràcter de Pla marc per al sector públic estatal del Principat d’Andorra (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20161222A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, true⟩]

/-- Reglament, del 22 de desembre del 2016, relatiu a l’adopció de les Normes internacionals de comptabilitat del sector públic amb el caràcter de Pla marc per al sector públic estatal del Principat d’Andorra

1 remisiones internas, 0 no resuelven. -/
theorem «R20161222A».remisiones : bienFormada «R20161222A» = true ∧ fallos «R20161222A» = [] := by
  decide +kernel

end AdLaw.Normas
