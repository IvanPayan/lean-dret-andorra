import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, de l’1 d’agost del 2018, de funcionament de la Mútua dels Empleats de l’Administració General i de l’Administració de Justícia (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20180801C» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4], false, true⟩,
    ⟨29360128000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, true⟩,
    ⟨1, 6291456000, none, true⟩,
    ⟨2, 6291456000, none, true⟩,
    ⟨3, 6291456000, none, true⟩,
    ⟨4, 6291456000, none, true⟩,
    ⟨5, 8388608000, none, true⟩,
    ⟨7, 8388608000, none, true⟩,
    ⟨6, 10485760000, none, true⟩]

/-- Reglament, de l’1 d’agost del 2018, de funcionament de la Mútua dels Empleats de l’Administració General i de l’Administració de Justícia

8 remisiones internas, 0 no resuelven. -/
theorem «R20180801C».remisiones : bienFormada «R20180801C» = true ∧ fallos «R20180801C» = [] := by
  decide +kernel

end AdLaw.Normas
