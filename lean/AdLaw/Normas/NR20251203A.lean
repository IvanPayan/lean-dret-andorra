import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 3 de desembre del 2025, del Servei d’Immigració (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20251203A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨33554432064, [1, 2, 3, 4], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨37748736064, [], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨0, 31457280000, some 3, false⟩,
    ⟨8, 31457280000, some 1, false⟩,
    ⟨10, 31457280000, some 1, false⟩,
    ⟨12, 31457280000, some 1, false⟩,
    ⟨14, 31457280000, some 2, false⟩,
    ⟨15, 31457280000, some 1, false⟩,
    ⟨16, 31457280000, some 2, false⟩,
    ⟨17, 31457280000, some 3, false⟩,
    ⟨19, 31457280000, some 3, false⟩,
    ⟨24, 31457280000, none, true⟩,
    ⟨3, 33554432000, none, false⟩,
    ⟨4, 33554432000, none, false⟩,
    ⟨5, 33554432000, none, false⟩,
    ⟨6, 33554432000, none, true⟩,
    ⟨7, 33554432000, none, true⟩,
    ⟨9, 33554432000, none, false⟩,
    ⟨11, 33554432000, none, true⟩,
    ⟨13, 33554432000, none, true⟩,
    ⟨18, 33554432000, none, false⟩,
    ⟨21, 33554432000, none, true⟩,
    ⟨22, 33554432000, none, false⟩,
    ⟨23, 33554432000, none, false⟩,
    ⟨25, 33554432000, none, false⟩,
    ⟨2, 33554432064, none, false⟩,
    ⟨20, 37748736000, none, true⟩,
    ⟨1, 79691776128, none, false⟩,
    ⟨26, 318767104000, some 30, false⟩]

/-- Reglament, del 3 de desembre del 2025, del Servei d’Immigració

27 remisiones internas, 2 no resuelven:
* cita 1: Article 16 bis. Requisits documentals específics per presentar les sol·licituds d’autorització de residència i treball per compte propi en inversió estrangera → «article 38 ter» (implícita): `articuloNoExiste`
* cita 26: Article 24. Pagament de les taxes en matèria d’immigració → «article 152.30» (implícita): `articuloNoExiste` -/
theorem «R20251203A».remisiones : bienFormada «R20251203A» = true ∧ fallos «R20251203A» = [
      ⟨1, .articuloNoExiste⟩,
      ⟨26, .articuloNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
