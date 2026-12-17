import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 19 de juliol del 2023, de productes alimentaris en monodosi exempts de ser prohibits per al consum (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20230719B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩,
    ⟨1, 6291456000, none, false⟩,
    ⟨2, 8388608000, none, false⟩,
    ⟨3, 8388608000, none, false⟩,
    ⟨4, 10485760000, none, false⟩]

/-- Reglament, del 19 de juliol del 2023, de productes alimentaris en monodosi exempts de ser prohibits per al consum

5 remisiones internas, 0 no resuelven. -/
theorem «R20230719B».remisiones : bienFormada «R20230719B» = true ∧ fallos «R20230719B» = [] := by
  decide +kernel

end AdLaw.Normas
