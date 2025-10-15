# TestProject — Robot Framework Automation Sample

This repository contains a small Robot Framework automation sample intended for portfolio showcase (not for distribution or production use).

## Project Structure

- `Tests/` — Robot test suites
- `Resources/` — shared resources such as keywords and locators
- `Data/` — test data files
- `Output/` — generated reports and logs (ignored by Git)

Key Robot outputs generated after a run:
- `output.xml`
- `report.html`
- `log.html`

## Prerequisites

- Python 3.8+
- pip

Install Robot Framework and common libraries:

```bash
pip install robotframework
```

If your tests require extra libraries (e.g., SeleniumLibrary), install them as needed:

```bash
pip install robotframework-seleniumlibrary
```

## Running Tests

From the project root:

```bash
robot -d Output Tests
```

- `-d Output` stores results in `Output/`
- `Tests` points Robot to the test suites directory

## Notes

- This project is for personal portfolio demonstration only.
- Generated artifacts under `Output/` and top-level `output.xml`, `report.html`, and `log.html` are ignored by Git via `.gitignore`.

## License

No license. All rights reserved. Portfolio showcase only.
