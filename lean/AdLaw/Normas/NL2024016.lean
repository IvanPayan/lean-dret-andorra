import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 16/2024, del 7 de novembre, del Raonador del Ciutadà (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2024016» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4], false, true⟩,
    ⟨41943040000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨2, 4194304000, none, false⟩,
    ⟨3, 10485760000, none, false⟩,
    ⟨1, 12582912000, some 4, false⟩,
    ⟨7, 18874368000, none, false⟩,
    ⟨4, 31457280000, some 7, false⟩,
    ⟨5, 31457280000, some 4, true⟩,
    ⟨6, 31457280000, some 5, true⟩,
    ⟨0, 69206016000, some 2, false⟩]

/-- Llei 16/2024, del 7 de novembre, del Raonador del Ciutadà

8 remisiones internas, 1 no resuelven:
* cita 0: Article 3. Funcions → «article 33, apartat 2» (implícita): `articuloNoExiste` -/
theorem «L2024016».remisiones : bienFormada «L2024016» = true ∧ fallos «L2024016» = [
      ⟨0, .articuloNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
