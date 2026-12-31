namespace TaskFlowBackend.Models;

//What the API sends back for a task. Kept separate from PersonalTask (the database model)
//so the API never exposes the owner/User, and `required` makes these fields required
//in the OpenAPI spec (non-nullable in the generated Dart client)
public class TaskResponse
{
    public required int Id { get; init; }
    public required bool Completed { get; init; }
    public required DateTime Created { get; init; }
    public required DateTime Deadline { get; init; }
    public required DateTime LastUpdated { get; init; }
    public required string Description { get; init; }
    public required RecurringType Recurring { get; init; }
    public required List<TaskTag> Tags { get; init; }

    public static TaskResponse FromTask(PersonalTask task) => new()
    {
        Id = task.Id,
        Completed = task.Completed,
        Created = task.Created,
        Deadline = task.Deadline,
        LastUpdated = task.LastUpdated,
        Description = task.Description,
        Recurring = task.Recurring,
        Tags = task.Tags
    };
}
