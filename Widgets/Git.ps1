function Get-GitInfo {


    $gitInfo = @{}


    # Check if Git exists

    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {

        $gitInfo.STATUS = "GIT NOT INSTALLED"

        return $gitInfo

    }



    # Check if current folder is a repository

    $repo = git rev-parse --show-toplevel 2>$null


    if (-not $repo) {

        $gitInfo.REPOSITORY = "NOT A REPO"

        $gitInfo.STATUS = "NO GIT REPOSITORY"

        return $gitInfo

    }



    # Repository name

    $gitInfo.REPOSITORY = Split-Path $repo -Leaf



    # Branch

    $branch = git branch --show-current

    if ($branch) {

        $gitInfo.BRANCH = $branch

    }
    else {

        $gitInfo.BRANCH = "DETACHED"

    }



    # Status

    $changes = git status --porcelain


    if ($changes) {

        $gitInfo.STATUS = "MODIFIED"

        $gitInfo.CHANGES = ($changes | Measure-Object).Count

    }
    else {

        $gitInfo.STATUS = "CLEAN"

        $gitInfo.CHANGES = "0"

    }



    # Last commit

    $commit = git log -1 --pretty=format:"%h %s" 2>$null


    if ($commit) {

        $gitInfo.LAST_COMMIT = $commit

    }


    return $gitInfo

}