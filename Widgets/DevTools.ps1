function Get-DevToolsInfo {


    $tools = @{}



    # Git
    $tools.GIT = if (Get-Command git -ErrorAction SilentlyContinue) {
        "INSTALLED"
    }
    else {
        "MISSING"
    }



    # Python
    $python = python --version 2>$null

    $tools.PYTHON = if ($python) {
        $python.Replace("Python ","")
    }
    else {
        "MISSING"
    }



    # Node
    $node = node --version 2>$null

    $tools.NODE = if ($node) {
        $node
    }
    else {
        "MISSING"
    }



    # Dotnet
    $dotnet = dotnet --version 2>$null

    $tools.DOTNET = if ($dotnet) {
        $dotnet
    }
    else {
        "MISSING"
    }



    # VS Code
    $tools.VSCODE = if (Get-Command code -ErrorAction SilentlyContinue) {
        "INSTALLED"
    }
    else {
        "MISSING"
    }



    return $tools

}