# HealthLens & HealthLens Voice

Informational medical report interpreter and pre-consultation planner built for **Track A (Gemini 4 Sprint)** and **Track B (Build with Google Gemini — Voice)**.

## Architecture & Safety Design

- **Multimodal Extraction (`backend/gemini_service.py`)**: Uses the unified `google-genai` SDK (`from google import genai`) to extract structured biomarker JSON (`test`, `value`, `unit`, `reference_range`, `report_flag`, `confidence`, `unreadable`). Never guesses unreadable values.
- **Deterministic Rule Engine (`backend/rules_engine.py`)**: All flags (`normal`, `low`, `high`, `borderline`, `critical_low`, `critical_high`, `unknown`) come strictly from fixed reference-range logic—never from the LLM. Uses printed report intervals first and falls back to sample adult ranges (labeled `[sample range, unverified]`) only when omitted. Covers 28 biomarkers with SI unit conversions (`mmol/L` ↔ `mg/dL`, `pmol/L` ↔ `pg/mL`, `umol/L` ↔ `mg/dL`, `nmol/L` ↔ `ng/mL`, etc.). **Clinical Notice**: Default fallback ranges are approximate adult sample ranges and **must be verified by a qualified clinician or against the performing laboratory's published reference intervals before any real clinical use.**
- **PII Redaction (`backend/pii_masker.py`)**: Masks patient names, UHIDs/MRNs, phone numbers, Aadhaar/PAN, emails, and addresses prior to model processing.
- **Red-Flag & Non-Diagnostic Guard**: Refuses diagnosis/prescription requests, halts lifestyle coaching when laboratory `CRITICAL` flags appear or when urgent clinical symptoms are described, and surfaces mandatory disclaimers in UI and PDF output.
- **ADK Agent Tools (`backend/agent.py`)**: Registers `extract_report`, `flag_values`, `explain`, `build_plan`, and `export_pdf` for Google ADK / Agent Runtime deployment.
- **1-Page Doctor Summary PDF (`backend/pdf_exporter.py`)**: Generates a clean single-page A4 clinical handover sheet.

## Quick Start (Local Development)

1. **Configure Environment (Optional for Synthetic Demo Mode, Required for Live Gemini Calls)**
   ```powershell
   Copy-Item .env.example .env
   # Edit .env to set GEMINI_MODEL and GOOGLE_API_KEY (or Vertex AI / Enterprise vars)
   ```

2. **Start Backend + Frontend**
   - **Unified Production Mode** (after `cd frontend && npm run build`):
     ```powershell
     .\.venv\Scripts\uvicorn.exe backend.main:app --host 127.0.0.1 --port 8000
     ```
     Open `http://127.0.0.1:8000`.
   - **Hot-Reload Dev Mode**:
     ```powershell
     # Terminal 1 (API on :8000)
     .\.venv\Scripts\uvicorn.exe backend.main:app --reload --port 8000

     # Terminal 2 (Vite UI on :5173)
     cd frontend
     npm run dev
     ```

3. **Run Verification Tests**
   ```powershell
   .\.venv\Scripts\pytest.exe -v
   ```
