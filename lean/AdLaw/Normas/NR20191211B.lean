import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, de l’11 de desembre del 2019, de la formació continuada, de les normes deontològiques i dels honoraris de la mediació (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20191211B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩]
  citas := [
    ⟨0, 6291456000, some 3, false⟩]

/-- Reglament, de l’11 de desembre del 2019, de la formació continuada, de les normes deontològiques i dels honoraris de la mediació

1 remisiones internas, 0 no resuelven. -/
theorem «R20191211B».remisiones : bienFormada «R20191211B» = true ∧ fallos «R20191211B» = [] := by
  decide +kernel

end AdLaw.Normas
