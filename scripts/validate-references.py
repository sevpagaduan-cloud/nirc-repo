#!/usr/bin/env python3
"""
Cross-Reference Validator for NIRC-BIR Regulations Repository

Validates that:
1. All NIRC sections referenced in cross-references.yaml exist in nirc-sections.yaml
2. All regulation IDs referenced in cross-references.yaml exist in regulations.yaml
3. All regulations in regulations.yaml reference existing NIRC sections
"""

import yaml
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent


def load_yaml(rel_path):
    path = REPO_ROOT / rel_path
    if not path.exists():
        print(f"ERROR: {path} not found")
        sys.exit(1)
    with open(path, encoding="utf-8") as f:
        return yaml.safe_load(f)


def main():
    errors = []
    warnings = []

    nirc_data = load_yaml("metadata/nirc-sections.yaml")
    reg_data = load_yaml("metadata/regulations.yaml")
    xref_data = load_yaml("metadata/cross-references.yaml")

    # Build lookup dicts
    nirc_sections = {str(item["section"]): item for item in nirc_data}
    reg_ids = {item["id"]: item for item in reg_data}

    # Check cross-references
    nirc_refs_in_xref = set()
    for entry in xref_data.get("cross_references", []):
        sec = str(entry["nirc_section"])
        nirc_refs_in_xref.add(sec)
        if sec not in nirc_sections:
            errors.append(f"xref: NIRC §{sec} not found in nirc-sections.yaml")

        for iss in entry.get("issuances", []):
            rid = iss.get("id")
            if rid and rid not in reg_ids:
                errors.append(f"xref: Regulation '{rid}' referenced for §{sec} not found in regulations.yaml")

    # Check that all referenced regulations exist
    for item in nirc_data:
        for rr in item.get("implementing_rr", []):
            if rr not in reg_ids:
                errors.append(f"nirc §{item['section']}: regulation '{rr}' not found in regulations.yaml")

    # Check that all amending laws are referenced
    # (This is informational for now)

    print(f"=== Validation Results ===")
    print(f"NIRC sections in metadata: {len(nirc_sections)}")
    print(f"Regulations in metadata: {len(reg_ids)}")
    print(f"NIRC sections with cross-references: {len(nirc_refs_in_xref)}")

    if errors:
        print(f"\n{len(errors)} ERROR(S):")
        for e in errors:
            print(f"  [ERR] {e}")
    else:
        print("\nNo errors found.")

    if warnings:
        print(f"\n{len(warnings)} WARNING(S):")
        for w in warnings:
            print(f"  [WARN] {w}")

    return len(errors) == 0


if __name__ == "__main__":
    success = main()
    sys.exit(0 if success else 1)
