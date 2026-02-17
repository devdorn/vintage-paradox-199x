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
- **Environment:** Paradox for Windows 7.0 (Borland era).
- **Languages:** 
    - **ObjectPAL:** The primary scripting language, embedded within binary UI files.
    - **Pascal:** Integrated via `.INC` and `.PAS` files (mostly found in the `lotto` project).
    - **DOS Scripts:** Legacy `.BAT` files for environment setup.

---

## Technical Context: Paradox "Binary Containers"

### The Challenge of Paradox Archaeology
Unlike modern environments where source code and UI definitions are separate (e.g., .pas and .dfm), Borland Paradox used a "Container" approach. Most source logic is **embedded** within the binary UI and report files:

- **.FSL (Forms):** Contains UI design AND embedded ObjectPAL methods.
- **.RSL (Reports):** Contains report layouts AND embedded logic.
- **.SSL (Scripts):** Standalone binary scripts.
- **.LSL (Libraries):** Binary code libraries.

### Source Extraction Strategy
Since original Paradox development environments are obsolete, we apply a "Linguistic Restoration" technique:
1. **Scanning:** We treat the binary files as text-containing containers.
2. **Heuristics:** We look for typical ObjectPAL markers like `method`, `endMethod`, `var`, `proc`, and comments (`//`, `;`).
3. **Co-location:** Extracted code is saved as `.pal` files directly alongside the source binary (e.g., `video.fsl` -> `video.fsl.pal`) to preserve the architectural context.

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
