import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 10 de maig del 2023, de desenvolupament del títol VIII de la Llei 42/2022, de l’1 de desembre, de l’economia digital, l’emprenedoria i innovació, relatiu a l’entorn controlat de proves o sandbox (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20230510B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, true⟩,
    ⟨1, 6291456000, none, true⟩]

/-- Reglament, del 10 de maig del 2023, de desenvolupament del títol VIII de la Llei 42/2022, de l’1 de desembre, de l’economia digital, l’emprenedoria i innovació, relatiu a l’entorn controlat de proves o sandbox

2 remisiones internas, 0 no resuelven. -/
theorem «R20230510B».remisiones : bienFormada «R20230510B» = true ∧ fallos «R20230510B» = [] := by
  decide +kernel

end AdLaw.Normas
