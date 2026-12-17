import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 8/2007, del 17 de maig, de regulació del Número d'Identificació Administrativa (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2007008» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨1, 4194304000, some 2, false⟩,
    ⟨3, 6291456000, none, false⟩,
    ⟨5, 10485760000, none, false⟩,
    ⟨2, 16777216000, some 2, false⟩,
    ⟨4, 16777216000, some 2, false⟩,
    ⟨6, 16777216000, none, false⟩,
    ⟨0, 20971520000, none, false⟩,
    ⟨7, 27262976000, none, false⟩]

/-- Llei 8/2007, del 17 de maig, de regulació del Número d'Identificació Administrativa

8 remisiones internas, 0 no resuelven. -/
theorem «L2007008».remisiones : bienFormada «L2007008» = true ∧ fallos «L2007008» = [] := by
  decide +kernel

end AdLaw.Normas
