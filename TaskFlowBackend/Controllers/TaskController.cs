using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using TaskFlowBackend.Extensions;
using TaskFlowBackend.Models;
using TaskFlowBackend.Repositories.TaskRepository;
using TaskFlowBackend.Repositories.UserRepository;

namespace TaskFlowBackend.Controllers;

[Authorize]
[ApiController]
[Route("api/[controller]")]
public class TaskController : ControllerBase
{
    private readonly IUserRepository _userRepository;
    private readonly ITaskRepository _taskRepository;
    public TaskController(IUserRepository userRepository, ITaskRepository taskRepository)
    {
        _userRepository = userRepository;
        _taskRepository = taskRepository;
    }

    [HttpPost(Name = "InsertTask")]
    public async Task<ActionResult<TaskResponse>> AddTask([FromBody] CreateTaskRequest request)
    {
        DateTime now = DateTime.UtcNow;
        PersonalTask task = new PersonalTask
        {
            Description = request.Description,
            Deadline = request.Deadline,
            Recurring = request.Recurring,
            //Distinct so sending ["Work", "Work"] stores Work once
            Tags = request.Tags.Distinct().ToList(),
            Created = now,
            LastUpdated = now,
            //Always take the owner from the token, never from the request body
            UserId = User.GetUserId()
        };

        await _taskRepository.CreateAsync(task);
        return CreatedAtAction(nameof(GetTask), new { id = task.Id }, TaskResponse.FromTask(task));
    }

    [HttpGet(Name = "GetTasks")]
    public async Task<List<TaskResponse>> GetTasks([FromQuery] int page = 1, [FromQuery] int pageSize = 25)
    {
        List<PersonalTask> tasks = await _taskRepository.GetAllAsync(page, pageSize, User.GetUserId());
        return tasks.Select(TaskResponse.FromTask).ToList();
    }

    [HttpGet("{id:int}", Name = "GetTask")]
    public async Task<ActionResult<TaskResponse>> GetTask(int id)
    {
        PersonalTask? task = await _taskRepository.GetByIdAsync(id, User.GetUserId());
        if (task == null)
        {
            return NotFound();
        }
        return TaskResponse.FromTask(task);
    }

    [HttpDelete("{id:int}", Name = "DeleteTask")]
    public async Task<ActionResult> DeleteTask(int id)
    {
        if (await _taskRepository.GetByIdAsync(id, User.GetUserId()) != null)
        {
            await _taskRepository.DeleteAsync(id);
            return NoContent();
        }
        return NotFound();
    }

    [HttpGet("count", Name = "GetTaskCount")]
    public async Task<int> GetTotalCount()
    {
        return await _taskRepository.GetTotalCountAsync(User.GetUserId());
    }

    [HttpPut("{id:int}", Name = "UpdateTask")]
    public async Task<ActionResult<TaskResponse>> UpdateTask(int id, [FromBody] UpdateTaskRequest request)
    {
        //Only finds tasks owned by the current user, so nobody can update someone else's task
        PersonalTask? task = await _taskRepository.GetByIdAsync(id, User.GetUserId());
        if (task == null)
        {
            return NotFound();
        }

        task.Description = request.Description;
        task.Deadline = request.Deadline;
        task.Recurring = request.Recurring;
        task.Tags = request.Tags.Distinct().ToList();
        task.Completed = request.Completed;
        task.LastUpdated = DateTime.UtcNow;

        await _taskRepository.UpdateAsync(task);
        return TaskResponse.FromTask(task);
    }
    
}
