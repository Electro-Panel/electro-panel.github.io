# Electro — Official Site, Documentation & Releases

Public website, user manuals (Web + printable A4 PDF), update manifest (`latest.json`), and Windows Desktop release downloads for **Electro — Panel & Schematic Studio**.

- **Website:** https://electro-panel.github.io/
- **User Manual (UK):** https://electro-panel.github.io/docs/
- **User Manual (EN):** https://electro-panel.github.io/docs/en.html
- **PDF Manuals:**
  - `docs/Electro-Manual-v1.0-UK.pdf`
  - `docs/Electro-Manual-v1.0-EN.pdf`
- **Downloads:** https://github.com/Electro-Panel/electro-panel.github.io/releases
- **Issues & Feedback:** https://github.com/Electro-Panel/electro-panel.github.io/issues

## Publishing a New Release
1. Upload the new Windows installers (`Electro_x.y.z_x64-setup.exe`, `.msi`) to a new **GitHub Release** in this repository.
2. Update `latest.json` with the new `version`, `publishedAt`, `downloadUrl`, and localized `summary`.
3. Update `index.html` and `docs/*.html` if needed, then regenerate the PDFs:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\build-pdfs.ps1
   ```
4. Commit and push to `main`. GitHub Pages deploys automatically.

## Author & License
© 2026 Dmytro Vialkov (Дмитро Вялков) · MIT License
