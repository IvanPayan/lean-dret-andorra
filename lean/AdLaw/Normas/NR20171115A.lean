import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 15 de novembre del 2017, regulador del Servei d’Atenció Domiciliària (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20171115A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 20971520000, none, true⟩,
    ⟨1, 23068672000, none, true⟩,
    ⟨2, 23068672000, none, false⟩,
    ⟨3, 23068672000, some 3, true⟩,
    ⟨4, 31457280000, none, true⟩,
    ⟨5, 31457280000, none, true⟩]

/-- Reglament, del 15 de novembre del 2017, regulador del Servei d’Atenció Domiciliària

6 remisiones internas, 0 no resuelven. -/
theorem «R20171115A».remisiones : bienFormada «R20171115A» = true ∧ fallos «R20171115A» = [] := by
  decide +kernel

end AdLaw.Normas
