# Philippine National Internal Revenue Code (NIRC) + BIR Regulations

A structured repository of the Philippine **National Internal Revenue Code (NIRC)** — Republic Act No. 8424 (Tax Reform Act of 1997), as amended — linked to all **Bureau of Internal Revenue (BIR) Revenue Regulations (RR)**, Revenue Memorandum Circulars (RMC), Revenue Memorandum Orders (RMO), and related issuances.

## Repository Structure

```
├── README.md                        # This file
├── nirc/                            # NIRC full text by Title
│   ├── index.md                     # Table of contents
│   ├── nirc-full-text.md            # Complete consolidated text
│   ├── nirc-sections-overview.md    # Section-by-section structure
│   ├── title-01/                    # Title I - Organization & Function of BIR
│   ├── title-02/                    # Title II - Tax on Income
│   ├── title-03/                    # Title III - Estate & Donor's Taxes
│   ├── title-04/                    # Title IV - Value Added Tax
│   ├── title-05/                    # Title V - Other Percentage Taxes
│   ├── title-06/                    # Title VI - Excise Tax on Certain Goods
│   ├── title-07/                    # Title VII - Documentary Stamp Tax
│   ├── title-08/                    # Title VIII - Remedies
│   ├── title-09/                    # Title IX - Compliance Requirements
│   ├── title-10/                    # Title X - Statutory Offenses & Penalties
│   ├── title-11/                    # Title XI - Allotment of Internal Revenue
│   ├── title-12/                    # Title XII - Oversight Committee
│   ├── title-13/                    # Title XIII - Repealing Provisions
│   └── title-14/                    # Title XIV - Final Provisions
├── regulations/                     # BIR issuances organized by type & year
│   ├── index.md                     # Master index of all issuances
│   ├── revenue-regulations/         # Revenue Regulations (RR)
│   ├── revenue-memo-circulars/      # Revenue Memorandum Circulars (RMC)
│   ├── revenue-memo-orders/         # Revenue Memorandum Orders (RMO)
│   └── other-issuances/            # RDAO, RAO, BIR Rulings, etc.
├── metadata/                        # Machine-readable structured data
│   ├── nirc-sections.yaml           # All NIRC sections with metadata
│   ├── regulations.yaml             # All BIR issuances with metadata
│   └── cross-references.yaml        # Regulation-to-NIRC provision mapping
└── scripts/                         # Utility scripts
    └── validate-references.py       # Script to cross-check references
```

## NIRC Structure (14 Titles)

| Title | Subject | Sections |
|-------|---------|----------|
| I | Organization and Function of the BIR | §§1–21 |
| II | Tax on Income | §§22–83 |
| III | Estate and Donor's Taxes | §§84–103 |
| IV | Value Added Tax | §§104–115 |
| V | Other Percentage Taxes | §§116–128 |
| VI | Excise Tax on Certain Goods | §§129–172 |
| VII | Documentary Stamp Tax | §§173–201 |
| VIII | Remedies | §§202–231 |
| IX | Compliance Requirements | §§232–246 |
| X | Statutory Offenses and Penalties | §§247–282 |
| XI | Allotment of Internal Revenue | §§283–289 |
| XII | Oversight Committee | §290 |
| XIII | Repealing Provisions | §291 |
| XIV | Final Provisions | §292 |

## Key Amending Laws

The NIRC has been substantially amended by:

| Law | Short Title | Year | Key Changes |
|-----|-------------|------|-------------|
| RA 8424 | Tax Reform Act of 1997 | 1997 | Enacted the current NIRC |
| RA 9337 | VAT Reform Act | 2005 | VAT rate increase, expanded VAT base |
| RA 9504 | Minimum Wage Earners Relief | 2008 | Exempted minimum wage earners from income tax |
| RA 10351 | Sin Tax Reform Act | 2012 | Reformed excise taxes on alcohol/tobacco |
| RA 10653 | - | 2015 | Adjusted statutory minimum wage exemption |
| RA 10963 | TRAIN Law | 2018 | Comprehensive tax reform package 1A |
| RA 11213 | Tax Amnesty Act | 2019 | Estate tax amnesty, general tax amnesty |
| RA 11346 | - | 2019 | Increased excise tax on tobacco |
| RA 11467 | - | 2020 | Excise tax on alcohol, e-cigarettes, heat-not-burn |
| RA 11534 | CREATE Act | 2021 | Corporate Recovery & Tax Incentives for Enterprises |
| RA 11976 | EOPT Act | 2024 | Ease of Paying Taxes |
| RA 12066 | CREATE MORE | 2024-2025 | Further corporate tax incentives |
| RA 12023 | VAT on Digital Services | 2024 | VAT on digital services providers |

## BIR Issuances by Type

| Type | Abbreviation | Description |
|------|-------------|-------------|
| Revenue Regulations | RR | Implement NIRC provisions; have general and permanent effect |
| Revenue Memorandum Circulars | RMC | Clarify/publish interpretations of tax laws |
| Revenue Memorandum Orders | RMO | Prescribe internal procedures/policies |
| Revenue Delegation of Authority Orders | RDAO | Delegate specific authorities |
| Revenue Administrative Orders | RAO | Govern internal administrative matters |
| BIR Rulings | - | Apply tax laws to specific fact situations |

## How to Contribute

1. **Add missing regulation content** — Place PDF/text in `regulations/` organized by year
2. **Update cross-references** — Edit `metadata/cross-references.yaml` to link regulations to specific NIRC sections
3. **Correct NIRC text** — The full text was sourced from publicly available versions; amendments may need verification against the Official Gazette
4. **Add amendment annotations** — Each section can note which amending law and implementing regulation applies

## Sources

- Lawphil.net — Full text of RA 8424 (NIRC) and amendments
- BIR.gov.ph — Official BIR issuances
- Official Gazette (officialgazette.gov.ph) — Republic Acts
- Supreme Court E-Library (elibrary.judiciary.gov.ph)
- National Tax Research Center (ntrc.gov.ph)

## License

This repository is for **informational and research purposes only**. The NIRC text and BIR issuances are public documents of the Republic of the Philippines. No copyright is claimed over the statutory text or official issuances.
