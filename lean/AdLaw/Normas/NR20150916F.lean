import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 16 de setembre del 2015, pel qual es regula el procediment participatiu per a l’adopció del Pla Nacional de Salut 2020 (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20150916F» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [], false, true⟩]
  citas := [
    ⟨0, 18874368000, none, false⟩,
    ⟨1, 18874368000, some 3, false⟩,
    ⟨2, 18874368000, none, true⟩]

/-- Reglament, del 16 de setembre del 2015, pel qual es regula el procediment participatiu per a l’adopció del Pla Nacional de Salut 2020

3 remisiones internas, 0 no resuelven. -/
theorem «R20150916F».remisiones : bienFormada «R20150916F» = true ∧ fallos «R20150916F» = [] := by
  decide +kernel

end AdLaw.Normas
