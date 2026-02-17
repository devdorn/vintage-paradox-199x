# Research & Findings - Paradox Archive

This document tracks technical discoveries and analysis results made during the preparation of the vintage Paradox codebase archive.

## Paradox Code Rescue Plan (Bereinigungsplan)

**Status:** Completed (2026-02-17)

### Summary of Reorganization
The codebase was found to be a massive collection of Paradox for Windows (Borland) applications. It was reorganized into a clean structure:
- **`src/deko`**: A commercial-scale deco/business application with over 1400 individual database artifacts.
- **`src/video`**: Movie management system.
- **`src/lotto`**: Lotto calculation scripts and Pascal code integration.
- **`src/pdxwin-7.0-patch`**: Preserved software patches for the Paradox environment.

### Cleanup Actions
- Initialized Git repository.
- Reorganized sub-projects into `src/` and renamed folders to lowercase for standard compliance.
- Binary data files (.DB, .PX) and temporary lock files (.LCK) are excluded from primary source tracking via `.gitignore` where appropriate, though some .DB files are kept for schema context.

---

## Technical Discoveries

### Character Encoding
**Analysis Date:** 2026-02-17
- **Findings:** Filenames contain German umlauts (e.g., `56WPRÜF.DB`), indicating an original **Code Page 850 (DOS)** or **Windows-1252** environment.
- **Encoding:** Text scripts and batch files appear to be in 8-bit extended ASCII.

### Platform & Versions
- **Environment:** Paradox for Windows 7.0 (likely Borland era).
- **Languages:** ObjectPAL (Paradox's scripting language), Pascal (integrated via .INC/.PAS files in the `lotto` project), and legacy DOS batch scripts.

---

## Historical Artifacts

### The "DEKO" Project
The `deko` folder represents a significant historical artifact, containing a high density of interrelated forms (.FSL), reports (.RSL), and validity checks (.VAL). It serves as a prime example of mid-90s Rapid Application Development (RAD) using database-centric tools.

---

## Author Attribution

**Confirmed Personal Code:**
- Application logic in `deko`, `video`, and `lotto`.
- Custom Paradox forms and reports.
- Pascal utility scripts.
