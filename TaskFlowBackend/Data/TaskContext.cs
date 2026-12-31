using Microsoft.EntityFrameworkCore;
using TaskFlowBackend.Models;

namespace TaskFlowBackend.Data;

public class TaskContext(DbContextOptions<TaskContext> options) : DbContext(options)
{
    public DbSet<PersonalTask> Tasks { get; set; }
    public DbSet<User> Users { get; set; }
    public DbSet<RefreshToken> RefreshTokens { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);
        modelBuilder.Entity<User>()
            .Property(b => b.ProfilePicture)
            .HasDefaultValue("Corpso_Twins.png");

        //Existing tasks (and inserts that omit the column) get an empty tag list instead of failing
        modelBuilder.Entity<PersonalTask>()
            .Property(t => t.Tags)
            .HasDefaultValueSql("'{}'");
    }
}