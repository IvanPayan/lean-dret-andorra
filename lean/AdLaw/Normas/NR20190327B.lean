import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 27 de març del 2019, que regula el procediment de rescabalament per part d’una tercera persona responsable (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190327B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩]
  citas := [
    ⟨4, 10485760000, none, false⟩,
    ⟨1, 346030080000, none, false⟩,
    ⟨0, 356515840000, none, false⟩,
    ⟨2, 373293056000, none, false⟩,
    ⟨3, 383778816000, none, false⟩]

/-- Reglament, del 27 de març del 2019, que regula el procediment de rescabalament per part d’una tercera persona responsable

5 remisiones internas, 4 no resuelven:
* cita 1: Article 5. Determinació de les despeses reclamables → «article 165» (implícita): `articuloNoExiste`
* cita 0: Article 5. Determinació de les despeses reclamables → «article 170» (implícita): `articuloNoExiste`
* cita 2: Article 5. Determinació de les despeses reclamables → «article 178» (implícita): `articuloNoExiste`
* cita 3: Article 5. Determinació de les despeses reclamables → «article 183» (implícita): `articuloNoExiste` -/
theorem «R20190327B».remisiones : bienFormada «R20190327B» = true ∧ fallos «R20190327B» = [
      ⟨1, .articuloNoExiste⟩,
      ⟨0, .articuloNoExiste⟩,
      ⟨2, .articuloNoExiste⟩,
      ⟨3, .articuloNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
