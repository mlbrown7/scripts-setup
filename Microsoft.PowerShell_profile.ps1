# ============================================================
# profile-snippets.ps1 — PowerShell profile additions
#
# Append to your profile once:
#   Get-Content C:\rabble\github\rabble-development\profile-snippets.ps1 | Add-Content $PROFILE
#
# Or open your profile manually and paste:
#   notepad $PROFILE
# ============================================================


# --- oh-my-posh ---
oh-my-posh --init --shell pwsh --config C:\Users\mlbro\source\matt-github\scripts-setup\posh-matt.omp.json | Invoke-Expression


# --- Docker ---

function Docker-ListAllContainers {
    docker ps -a --format "table{{.ID}}`t{{.Names}}`t{{.Image}}`t{{.RunningFor}}`t{{.Status}}"
}
Set-Alias d-ps Docker-ListAllContainers

function Docker-RabbleStart {
    docker start localstack
    docker start postgres-rabble
    Write-Host "Containers started."
	& "C:\rabble-source\rabble-development\init-rabble-localstack.ps1"
}
Set-Alias d-rabble Docker-RabbleStart

function Docker-RabbleStop {
    docker stop localstack
    docker stop postgres-rabble
}
Set-Alias d-rabble-stop Docker-RabbleStop


# --- AWS CLI pointed at LocalStack ---
# Uses the 'rabblelocal' profile configured by 04-aws-configure.ps1

function laws {
    aws @args --profile rabblelocal --endpoint-url http://localhost:4566
}


# --- Git ---

function Git-FetchAll {
    git fetch -p
}
Set-Alias git-fetch Git-FetchAll

function Git-PullClean {
    git pull
    git clean -f -d
}
Set-Alias git-pull Git-PullClean
