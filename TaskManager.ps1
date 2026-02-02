param (
    [string]$Command,
    [string]$Argument
)

$tasksFile = "tasks.json"

function Get-Tasks {
    if (Test-Path $tasksFile) {
        $json = Get-Content $tasksFile -Raw | ConvertFrom-Json
        # Handle case where single object is returned vs array
        if ($json -isnot [array]) {
            return @($json)
        }
        return $json
    }
    return @()
}

function Save-Tasks ($tasks) {
    if (-not $tasks -or $tasks.Count -eq 0) {
        "[]" | Set-Content $tasksFile
        return
    }
    # Force array structure so we always get [ ... ] in JSON
    @($tasks) | ConvertTo-Json -Depth 2 | Set-Content $tasksFile
}

function Add-Task ($description) {
    if (-not $description) {
        Write-Host "Error: Description is required." -ForegroundColor Red
        return
    }

    $tasks = Get-Tasks
    # Simple ID generation: max ID + 1 or 0
    $maxId = -1
    if ($tasks.Count -gt 0) {
        $tasks | ForEach-Object { if ($_.id -gt $maxId) { $maxId = $_.id } }
    }
    $newId = $maxId + 1

    $newTask = [PSCustomObject]@{
        id = $newId
        description = $description
        status = "pending"
    }

    $tasks += $newTask
    Save-Tasks $tasks
    Write-Host "Task added: '$description' (ID: $newId)" -ForegroundColor Green
}

function List-Tasks {
    $tasks = Get-Tasks
    if ($tasks.Count -eq 0) {
        Write-Host "No tasks found." -ForegroundColor Yellow
        return
    }

    Write-Host "ID    Status      Description"
    Write-Host "-----------------------------"
    foreach ($task in $tasks) {
        Write-Host ("{0,-5} {1,-10} {2}" -f $task.id, $task.status, $task.description)
    }
}

function Remove-Task ($id) {
    if (-not $id) {
        Write-Host "Error: ID is required." -ForegroundColor Red
        return
    }
    $id = [int]$id

    $tasks = Get-Tasks
    $target = $tasks | Where-Object { $_.id -eq $id }

    if ($target) {
        $tasks = $tasks | Where-Object { $_.id -ne $id }
        # Ensure it's still an array if only one item remains
        if ($tasks -isnot [array] -and $tasks -ne $null) {
            $tasks = @($tasks)
        }
        Save-Tasks $tasks
        Write-Host "Task $id removed." -ForegroundColor Green
    } else {
        Write-Host "Task with ID $id not found." -ForegroundColor Red
    }
}

# Main routing
switch ($Command) {
    "add" { Add-Task $Argument }
    "list" { List-Tasks }
    "remove" { Remove-Task $Argument }
    Default {
        Write-Host "Usage:"
        Write-Host "  .\TaskManager.ps1 add <description>"
        Write-Host "  .\TaskManager.ps1 list"
        Write-Host "  .\TaskManager.ps1 remove <id>"
    }
}
