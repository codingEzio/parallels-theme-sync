## ADR-001 | 2026-12-29 | Manage parallels-theme-sync through Z-Platform

Compile the Nim executable and check CLI argument handling without
addressing a guest. Keep the Windows theme script embedded and the VM
selection unchanged.

Keep app.toml as the primary declaration. Run just test for the local
checks and zp doctor parallels-theme-sync before delivery. Clean
preserves generated platform files in a dated backup.
