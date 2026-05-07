# About This Repository

## Purpose

This repository provides a structured, cross-referenced compilation of the Philippine **National Internal Revenue Code (NIRC)** and all **Bureau of Internal Revenue (BIR) regulations** issued to implement it. It is designed for:

- Tax practitioners and accountants needing quick access to the NIRC linked to implementing regulations
- Legal researchers tracking amendments and regulatory history
- Students of Philippine taxation
- Software developers building tax compliance tools

## Data Sources

| Source | Content | URL |
|--------|---------|-----|
| Lawphil.net | Full text of RA 8424 (NIRC) and amendments | https://lawphil.net |
| BIR Official Website | Revenue Regulations, RMCs, RMOs, RDAOs | https://bir.gov.ph |
| Official Gazette | Republic Acts (official versions) | https://officialgazette.gov.ph |
| Supreme Court E-Library | Court decisions interpreting the NIRC | https://elibrary.judiciary.gov.ph |
| National Tax Research Center | Tax research and reference materials | https://ntrc.gov.ph |

## Key Amending Laws

### RA 10963 — TRAIN Law (2018)
The Tax Reform for Acceleration and Inclusion (TRAIN) Law was the first package of the Comprehensive Tax Reform Program. It:
- Lowered personal income tax rates
- Restructured excise taxes on automobiles, petroleum, tobacco, and sugar-sweetened beverages
- Expanded the VAT base
- Eased the estate tax from a graduated rate system to a flat 6% rate

### RA 11213 — Tax Amnesty Act (2019)
Provided for:
- Estate tax amnesty (reduced rates and penalty condonation for estates of decedents dying on or before December 31, 2017)
- General tax amnesty for delinquent accounts

### RA 11534 — CREATE Act (2021)
The Corporate Recovery and Tax Incentives for Enterprises Act:
- Reduced the corporate income tax rate from 30% to 25% (20% for micro/small enterprises)
- Reformed the fiscal incentives system
- Rationalized tax-free exchanges under Section 40(C)(2)

### RA 11976 — EOPT Act (2024)
The Ease of Paying Taxes Act:
- Simplified taxpayer classification (micro, small, medium, large)
- Shifted VAT to accrual basis
- Reformed invoicing and registration requirements
- Streamlined administrative procedures

### RA 12066 — CREATE MORE (2024–2025)
Further enhanced the CREATE Act by:
- Introducing the Enhanced Deductions Regime (EDR) for Registered Business Enterprises (RBEs)
- Amending VAT zero-rating provisions
- Adjusting withholding tax rules

### RA 12023 — VAT on Digital Services (2024)
Extended VAT to digital services provided by non-resident digital service providers.

## Repository Structure

```
├── mkdocs.yml              # MkDocs configuration
├── README.md               # Root documentation
├── docs/                   # Website content
│   ├── index.md            # Homepage
│   ├── nirc/               # NIRC by Title
│   ├── regulations/        # BIR issuances index
│   └── metadata/           # Cross-references
├── nirc/                   # Raw NIRC source
│   ├── nirc-full-text.md   # Complete text (534 KB)
│   └── title-*/            # Per-title directories
├── regulations/            # Raw regulations source
├── metadata/               # YAML structured data
│   ├── nirc-sections.yaml  # All 291 sections
│   ├── regulations.yaml    # Key regulations
│   └── cross-references.yaml # Bidirectional mapping
└── scripts/                # Validation utilities
```

## How to Contribute

1. **Add missing regulations** — Place PDF/text in `regulations/revenue-regulations/YYYY/`
2. **Update cross-references** — Edit `metadata/cross-references.yaml`
3. **Correct NIRC text** — Verify against Official Gazette; submit corrections
4. **Add amendment annotations** — Note which amending law and implementing regulation applies to each section

## Disclaimer

This repository is provided for **informational and research purposes only**. While efforts have been made to ensure accuracy, the official text of the NIRC and BIR issuances as published in the Official Gazette or by the BIR shall prevail in all legal matters. This is not a substitute for professional legal or tax advice.

## License

The NIRC text and BIR issuances are public documents of the Republic of the Philippines. No copyright is claimed over statutory text or official issuances.
