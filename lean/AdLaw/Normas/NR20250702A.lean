import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 2 de juliol del 2025, relatiu a la qualificació inicial i la formació contínua dels conductors de determinats vehicles destinats al transport de mercaderies o de viatgers per carretera (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20250702A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩]
  citas := [
    ⟨6, 2097152000, some 2, false⟩,
    ⟨8, 2097152000, some 2, false⟩,
    ⟨9, 2097152000, some 2, false⟩,
    ⟨3, 8388608000, none, false⟩,
    ⟨4, 10485760000, some 2, false⟩,
    ⟨5, 10485760000, some 3, false⟩,
    ⟨7, 10485760000, none, false⟩,
    ⟨11, 10485760000, some 3, false⟩,
    ⟨1, 12582912000, none, false⟩,
    ⟨2, 12582912000, none, false⟩,
    ⟨0, 14680064000, none, false⟩,
    ⟨10, 14680064000, none, false⟩]

/-- Reglament, del 2 de juliol del 2025, relatiu a la qualificació inicial i la formació contínua dels conductors de determinats vehicles destinats al transport de mercaderies o de viatgers per carretera

12 remisiones internas, 0 no resuelven. -/
theorem «R20250702A».remisiones : bienFormada «R20250702A» = true ∧ fallos «R20250702A» = [] := by
  decide +kernel

end AdLaw.Normas
