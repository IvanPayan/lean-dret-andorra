import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 2/2022, del 20 de gener, per a l’adaptació de la societat pública Centre de Tractament de Residus d’Andorra, SA com a instrument de gestió directa (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2022002» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, false⟩,
    ⟨1, 2097152000, none, false⟩,
    ⟨2, 2097152000, none, false⟩,
    ⟨3, 12582912000, none, false⟩,
    ⟨4, 12582912000, none, false⟩,
    ⟨5, 12582912000, none, false⟩,
    ⟨6, 14680064000, none, false⟩]

/-- Llei 2/2022, del 20 de gener, per a l’adaptació de la societat pública Centre de Tractament de Residus d’Andorra, SA com a instrument de gestió directa

7 remisiones internas, 0 no resuelven. -/
theorem «L2022002».remisiones : bienFormada «L2022002» = true ∧ fallos «L2022002» = [] := by
  decide +kernel

end AdLaw.Normas
