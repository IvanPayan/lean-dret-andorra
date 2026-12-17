import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 9 de novembre del 2022, que regula el procediment per a l’accés a la informació pública (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20221109A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨1, 6291456000, some 1, false⟩,
    ⟨2, 6291456000, some 1, false⟩,
    ⟨0, 27262976000, some 4, false⟩]

/-- Reglament, del 9 de novembre del 2022, que regula el procediment per a l’accés a la informació pública

3 remisiones internas, 1 no resuelven:
* cita 0: Article 3. Procediment per a l’accés a la informació pública → «article 13.4» (implícita): `articuloNoExiste` -/
theorem «R20221109A».remisiones : bienFormada «R20221109A» = true ∧ fallos «R20221109A» = [
      ⟨0, .articuloNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
