import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 7 de juny del 2017, regulador de les normes deontològiques de la professió de saig (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20170607D» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩]
  citas := [
    ⟨0, 4194304000, some 4, false⟩,
    ⟨1, 10485760000, some 2, false⟩,
    ⟨2, 10485760000, some 3, false⟩,
    ⟨3, 12582912000, some 1, false⟩]

/-- Reglament, del 7 de juny del 2017, regulador de les normes deontològiques de la professió de saig

4 remisiones internas, 1 no resuelven:
* cita 0: Article 3. Deures i obligacions → «apartat 4 de l’article 2» (implícita): `apartadoNoExiste` -/
theorem «R20170607D».remisiones : bienFormada «R20170607D» = true ∧ fallos «R20170607D» = [
      ⟨0, .apartadoNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
