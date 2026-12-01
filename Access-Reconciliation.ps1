
# LAB 3 - IAM Access Reconciliation
# Purpose: Compare approved and actual access


# Step 1: Locate employee CSV

$InputPath = Join-Path $PSScriptRoot "IAM_Employees.csv"


# Step 2: Stop if the file is missing
if (-not (Test-Path -LiteralPath $InputPath -PathType Leaf)) {
    Write-Host "ERROR: Employee CSV file not found." -ForegroundColor Red
    Write-Host "Expected location: $InputPath"
    return
}

# Step 3: Import employee data
$ImportedEmployees = Import-Csv -LiteralPath $InputPath -ErrorAction Stop

# Step 4: Validate required CSV columns
$RequiredColumns = @("Name", "Approved", "Actual")

if ($ImportedEmployees.Count -eq 0) {
    Write-Host "ERROR: Employee CSV contains no records." -ForegroundColor Red
    return
}

foreach ($Column in $RequiredColumns) {
    if ($Column -notin $ImportedEmployees[0].PSObject.Properties.Name) {
        Write-Host "ERROR: Missing required column: $Column" -ForegroundColor Red
        return
    }
}


# Step 5: Validate employee records
foreach ($Employee in $ImportedEmployees) {

    if (
        [string]::IsNullOrWhiteSpace($Employee.Name) -or
        [string]::IsNullOrWhiteSpace($Employee.Approved) -or
        [string]::IsNullOrWhiteSpace($Employee.Actual)
    ) {
        Write-Host "ERROR: Incomplete employee record detected." -ForegroundColor Red
        Write-Host "Employee: $($Employee.Name)"
        Write-Host "Notify the appropriate team for verification."
        return
    }
}


# Step 2: Start an empty results collection
$Results = @()

# Step 3: Check each employee
foreach ($Employee in $ImportedEmployees) {

    $ApprovedGroups = $Employee.Approved -split ";"
    $ActualGroups = $Employee.Actual -split ";"

    # Identify missing access
    $MissingGroups = @($ApprovedGroups | Where-Object {
        $_ -notin $ActualGroups
    })

    # Identify excessive access
    $ExcessiveGroups = @($ActualGroups | Where-Object {
        $_ -notin $ApprovedGroups
    })

    # Determine whether review is needed
    $NeedsReview = ($MissingGroups.Count -gt 0) -or ($ExcessiveGroups.Count -gt 0)

    # Create an audit record
    $Result = [PSCustomObject]@{
        Employee        = $Employee.Name
        MissingAccess   = $MissingGroups -join ", "
        ExcessiveAccess = $ExcessiveGroups -join ", "
        NeedsReview     = $NeedsReview
    }

    # Add the record to our results
    $Results += $Result
}

# Step 4: Display results
$Results | Format-Table -AutoSize

# Step 5: Save the full reconciliation report
$FullReportPath = Join-Path $PSScriptRoot "Full_Reconciliation_Report.csv"

$Results | Export-Csv -Path $FullReportPath -NoTypeInformation

# Step 6: Identify employees needing review
$Exceptions = @($Results | Where-Object {
    $_.NeedsReview -eq $true
})

# Step 7: Save exception report
$ExceptionReportPath = Join-Path $PSScriptRoot "Exception_Report.csv"

$Exceptions | Export-Csv -Path $ExceptionReportPath -NoTypeInformation

Write-Host "Full report saved to: $FullReportPath"
Write-Host "Exception report saved to: $ExceptionReportPath"

