import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 24 de novembre del 2021, del comitè mèdic del Cos Penitenciari (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20211124C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, false⟩,
    ⟨1, 4194304000, none, false⟩,
    ⟨2, 4194304000, none, false⟩,
    ⟨3, 4194304000, none, false⟩,
    ⟨6, 4194304000, none, false⟩,
    ⟨7, 4194304000, none, false⟩,
    ⟨8, 4194304000, none, false⟩,
    ⟨9, 4194304000, none, false⟩,
    ⟨14, 4194304000, none, false⟩,
    ⟨15, 4194304000, none, false⟩,
    ⟨4, 10485760000, some 2, false⟩,
    ⟨10, 12582912000, some 2, false⟩,
    ⟨11, 12582912000, some 3, false⟩,
    ⟨12, 12582912000, some 4, false⟩,
    ⟨13, 12582912000, some 5, false⟩,
    ⟨5, 14680064000, none, false⟩]

/-- Reglament, del 24 de novembre del 2021, del comitè mèdic del Cos Penitenciari

16 remisiones internas, 0 no resuelven. -/
theorem «R20211124C».remisiones : bienFormada «R20211124C» = true ∧ fallos «R20211124C» = [] := by
  decide +kernel

end AdLaw.Normas
