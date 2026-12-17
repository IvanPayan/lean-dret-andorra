import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 20 de juny del 2007, sobre l'expedició de títols d'ensenyament obligatori, postobligatori de caràcter estatal (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20070620C» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := []

/-- Reglament, del 20 de juny del 2007, sobre l'expedició de títols d'ensenyament obligatori, postobligatori de caràcter estatal

0 remisiones internas, 0 no resuelven. -/
theorem «R20070620C».remisiones : bienFormada «R20070620C» = true ∧ fallos «R20070620C» = [] := by
  decide +kernel

end AdLaw.Normas
