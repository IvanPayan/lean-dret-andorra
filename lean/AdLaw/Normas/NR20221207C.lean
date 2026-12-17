import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 7 de desembre del 2022, relatiu al temps de treball, les pauses i els períodes de descans dels treballadors mòbils que participen en activitats de transport públic de viatgers i de mercaderies (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20221207C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩]
  citas := []

/-- Reglament, del 7 de desembre del 2022, relatiu al temps de treball, les pauses i els períodes de descans dels treballadors mòbils que participen en activitats de transport públic de viatgers i de mercaderies

0 remisiones internas, 0 no resuelven. -/
theorem «R20221207C».remisiones : bienFormada «R20221207C» = true ∧ fallos «R20221207C» = [] := by
  decide +kernel

end AdLaw.Normas
