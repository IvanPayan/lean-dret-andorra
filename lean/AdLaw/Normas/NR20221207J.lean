import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 7 de desembre del 2022, de les prestacions tècniques i tecnològiques de serveis socials i sociosanitaris (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20221207J» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨1, 12582912000, none, true⟩,
    ⟨2, 12582912000, none, true⟩,
    ⟨3, 18874368000, none, true⟩,
    ⟨4, 18874368000, none, true⟩,
    ⟨5, 20971520000, none, false⟩,
    ⟨6, 20971520000, none, true⟩,
    ⟨7, 20971520000, none, false⟩,
    ⟨8, 23068672000, none, false⟩,
    ⟨0, 33554432000, none, true⟩]

/-- Reglament, del 7 de desembre del 2022, de les prestacions tècniques i tecnològiques de serveis socials i sociosanitaris

9 remisiones internas, 1 no resuelven:
* cita 0: Article 9. Requisits per a l’acreditació → «article 16» (explícita): `articuloNoExiste` -/
theorem «R20221207J».remisiones : bienFormada «R20221207J» = true ∧ fallos «R20221207J» = [
      ⟨0, .articuloNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
