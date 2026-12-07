param(
    [string]$branch = 'main',
    [string]$author = 'github-actions[bot]',
    [string]$email = '41898282+github-actions[bot]@users.noreply.github.com',
    [string]$message = 'chore: automatically update some content',
    [string]$path = '.'
)

git -c core.safecrlf=false add -u -- $path
if ($LASTEXITCODE -ne 0) { throw 'Unable to stage changes.' }

$change = git diff --cached --name-only
if (-not $change) {
    Write-Host 'No changes to commit.' -ForegroundColor Green
    return
}

git -c user.name="$author" -c user.email="$email" commit --no-gpg-sign -m "$message"
if ($LASTEXITCODE -ne 0) { throw 'Unable to commit changes.' }

# Push changes
$retryDelay = 15
for ($i = 0; $i -lt 5; $i++) {
    Write-Host 'Rebasing local branch before push ...' -ForegroundColor Cyan
    git pull --rebase origin $branch
    if ($LASTEXITCODE -ne 0) {
        git rebase --abort 2>$null
        throw 'Unable to rebase changes safely; review the conflicting manifests.'
    }
    Write-Host 'Pushing updates ...' -ForegroundColor Cyan
    git push origin "HEAD:refs/heads/$branch"
    if ($LASTEXITCODE -ne 0) {
        Write-Warning 'Push failed.'
        Write-Warning "Retrying in $retryDelay seconds..."
        Start-Sleep -Seconds $retryDelay
        continue
    }
    $change
    return
}
throw "Unable to push $branch after five attempts."
