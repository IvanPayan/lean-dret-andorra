import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, de l’11 de setembre del 2019, pel qual es regula el finançament de les fórmules magistrals per part de la Caixa Andorrana de Seguretat Social (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190911A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 8388608000, some 3, false⟩,
    ⟨1, 8388608000, some 2, false⟩,
    ⟨2, 8388608000, some 1, false⟩]

/-- Reglament, de l’11 de setembre del 2019, pel qual es regula el finançament de les fórmules magistrals per part de la Caixa Andorrana de Seguretat Social

3 remisiones internas, 0 no resuelven. -/
theorem «R20190911A».remisiones : bienFormada «R20190911A» = true ∧ fallos «R20190911A» = [] := by
  decide +kernel

end AdLaw.Normas
