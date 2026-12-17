import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 17 d’agost del 2022, del port i l’ús de les armes de foc i dels mitjans coercitius autoritzats als membres del Cos Penitenciari (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20220817D» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5, 6, 7], false, true⟩]
  citas := [
    ⟨1, 10485760000, none, true⟩,
    ⟨7, 10485760000, some 1, false⟩,
    ⟨2, 18874368000, some 1, true⟩,
    ⟨3, 20971520000, none, false⟩,
    ⟨4, 20971520000, none, false⟩,
    ⟨6, 20971520000, none, false⟩,
    ⟨11, 20971520000, none, false⟩,
    ⟨12, 20971520000, none, false⟩,
    ⟨13, 20971520000, none, false⟩,
    ⟨14, 20971520000, none, false⟩,
    ⟨15, 20971520000, none, false⟩,
    ⟨17, 20971520000, none, false⟩,
    ⟨18, 20971520000, none, false⟩,
    ⟨19, 20971520000, none, false⟩,
    ⟨10, 23068672000, some 4, false⟩,
    ⟨5, 25165824000, some 3, false⟩,
    ⟨20, 27262976000, some 1, false⟩,
    ⟨21, 27262976000, some 2, false⟩,
    ⟨16, 29360128000, none, false⟩,
    ⟨0, 33554432000, none, true⟩,
    ⟨8, 33554432000, none, false⟩,
    ⟨9, 33554432000, none, false⟩]

/-- Reglament, del 17 d’agost del 2022, del port i l’ús de les armes de foc i dels mitjans coercitius autoritzats als membres del Cos Penitenciari

22 remisiones internas, 0 no resuelven. -/
theorem «R20220817D».remisiones : bienFormada «R20220817D» = true ∧ fallos «R20220817D» = [] := by
  decide +kernel

end AdLaw.Normas
