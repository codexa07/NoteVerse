# PowerShell script to initialize NoteVerseDB on LocalDB using System.Data.SqlClient
$sqlFile = Join-Path $PSScriptRoot "App_Data\schema.sql"
$sqlScript = Get-Content -Path $sqlFile -Raw

# Replace GO statements with batch splitters
$batches = $sqlScript -split "(?m)^\s*GO\s*$"

$connString = "Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=master;Integrated Security=True;"
$conn = New-Object System.Data.SqlClient.SqlConnection($connString)

try {
    $conn.Open()
    Write-Host "Connected to SQL Server (localdb)\MSSQLLocalDB successfully."
    
    foreach ($batch in $batches) {
        $trimmed = $batch.Trim()
        if (-not [string]::IsNullOrWhiteSpace($trimmed)) {
            $cmd = $conn.CreateCommand()
            $cmd.CommandText = $trimmed
            $cmd.CommandTimeout = 60
            $null = $cmd.ExecuteNonQuery()
        }
    }
    Write-Host "Database NoteVerseDB created and seeded successfully!"
}
catch {
    Write-Error "Database creation failed: $_"
    exit 1
}
finally {
    if ($conn.State -eq [System.Data.ConnectionState]::Open) {
        $conn.Close()
    }
}
