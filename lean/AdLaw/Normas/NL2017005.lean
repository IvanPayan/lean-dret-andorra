import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 5/2017, del 29 de març, de creació del Grup d’Ex Síndics i Ex Consellers Generals (GESCO) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2017005» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩]
  citas := []

/-- Llei 5/2017, del 29 de març, de creació del Grup d’Ex Síndics i Ex Consellers Generals (GESCO)

0 remisiones internas, 0 no resuelven. -/
theorem «L2017005».remisiones : bienFormada «L2017005» = true ∧ fallos «L2017005» = [] := by
  decide +kernel

end AdLaw.Normas
