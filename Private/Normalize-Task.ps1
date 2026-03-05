function Normalize-Task {
    param(
        [Parameter(Mandatory=$true)]
        [object]$TaskObject
    )

    [PSCustomObject]@{
        Id               = [int]$TaskObject.Id
        Title            = [string]$TaskObject.Title
        Topic            = [string]$TaskObject.Topic
        Difficulty       = [int]$TaskObject.Difficulty
        Task             = [string]$TaskObject.Task
        Hint             = [string]$TaskObject.Hint
        OutputExample    = [string]$TaskObject.OutputExample
        EstimatedTimeMin = [int]$TaskObject.EstimatedTimeMin
        Author           = [string]$TaskObject.Author
    }
}