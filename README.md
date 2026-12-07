# Blinkit Delivery SLA Diagnostic

This repository contains the complete simulated data analytics project.

## Google Sheets workbook
The workbook `blinkit_analysis_google_sheets_import.xlsx` is designed to be opened in **Google Sheets**, not to require desktop Excel.

1. Upload the `.xlsx` file to Google Drive.
2. Right-click it and choose **Open with → Google Sheets**.
3. Check `Focus Minutes`, `Cells`, `Cell Stats` and `Heat Table`.
4. Confirm formulas calculate and `Matches Part B?` says `Yes` for all three focus cells.
5. Submit a committed `.xlsx` workbook in the GitHub repo. In Google Sheets use **File → Download → Microsoft Excel (.xlsx)** and commit that downloaded file. The assignment accepts this route.

The Heat Table is a grouped pivot-style summary with conditional formatting. The assignment accepts the grouped layout as static values if a Sheets pivot downloads as plain values.

## Rebuild database and exports
Use Python 3.9+:
```bash
python3 generate_data.py
```
The generator uses the fixed seed 1010. Do not edit the script or hand-edit CSV exports.

## Repository contents
- `docs/requirements.md`: Part A
- `generate_data.py`, `blinkit_sla.db`, SQL scripts: Part B
- Five CSV exports: Part B
- `blinkit_analysis_google_sheets_import.xlsx`: Google Sheets import workbook, Part C
- `docs/dashboard_spec.md`: Part D Tableau Public specification
- `docs/one_page_report.md`: Part D report
- `ai_log.md`: Part D AI workflow log

All data is simulated and does not describe real Blinkit operations.
