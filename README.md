# IAM Access Reconciliation Automation

## Project Overview

This project demonstrates an Identity Governance and Administration (IGA) access reconciliation workflow using PowerShell.

The script compares approved employee access against actual group memberships, identifies discrepancies, and generates CSV audit reports.

The project uses simulated employee data and does not modify Active Directory or Microsoft Entra ID permissions.

## Technologies Used

- Windows PowerShell 5.1
- CSV data processing
- Identity and Access Management (IAM)
- Identity Governance and Administration (IGA)
- Access reconciliation and exception reporting

## Key Features

- Imports employee access records from a CSV file.
- Compares approved access against actual access.
- Detects missing and excessive group memberships.
- Flags employees requiring review.
- Generates full reconciliation and exception-only reports.
- Validates that the input file exists.
- Checks for required CSV columns.
- Detects incomplete employee records.
- Uses portable file paths through `$PSScriptRoot`.

## Sample Audit Findings

| Employee | Missing Access | Excessive Access | Needs Review |
|---|---|---|---|
| Sarah | FinanceUsers | HRPayroll | True |
| Michael | None | None | False |
| David | HRUsers | None | True |

## How to Run

1. Download the project files into the same folder.
2. Ensure `IAM_Employees.csv` contains the required `Name`, `Approved`, and `Actual` columns.
3. Open Windows PowerShell.
4. Run the script using its full path, for example:

   `& "C:\IAM-Lab3\Access-Reconciliation.ps1"`

5. Review the generated `Full_Reconciliation_Report.csv` and `Exception_Report.csv` files.

## Security Considerations

The script follows a fail-safe approach to missing or incomplete input data. If required information is unavailable, processing stops rather than generating potentially misleading audit results.

Access discrepancies are flagged for review rather than automatically changing user permissions.

## Future Enhancements

- Integrate with Microsoft Entra ID.
- Retrieve real group memberships from an authorized test environment.
- Add logging and structured error reporting.
- Expand reconciliation to larger employee datasets.
- Explore access certification and approval workflows.

## Project Purpose

This lab was developed to strengthen practical skills in PowerShell automation, identity governance, least privilege, access reviews, and audit reporting.