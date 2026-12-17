import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 15/2020, del 26 de novembre, de mesures urgents en matèria d’arrendaments de finques urbanes i de millora del poder adquisitiu (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2020015» : Norma where
  articulos := [
    ⟨2097152000, [], true, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨8388608000, [], false, true⟩]
  citas := []

/-- Llei 15/2020, del 26 de novembre, de mesures urgents en matèria d’arrendaments de finques urbanes i de millora del poder adquisitiu

0 remisiones internas, 0 no resuelven. -/
theorem «L2020015».remisiones : bienFormada «L2020015» = true ∧ fallos «L2020015» = [] := by
  decide +kernel

end AdLaw.Normas
