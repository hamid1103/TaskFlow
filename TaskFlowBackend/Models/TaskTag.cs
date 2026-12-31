namespace TaskFlowBackend.Models;

//Stored as a Postgres enum ("tag"); a task holds an array of these (tag[])
public enum TaskTag
{
    Work,
    Personal,
    Home,
    Errands,
    School
}
