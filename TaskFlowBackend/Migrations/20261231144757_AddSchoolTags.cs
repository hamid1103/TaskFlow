using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace TaskFlowBackend.Migrations
{
    /// <inheritdoc />
    public partial class AddSchoolTags : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AlterDatabase()
                .Annotation("Npgsql:Enum:recurring", "bi_weekly,daily,monthly,none,weekly")
                .Annotation("Npgsql:Enum:tag", "errands,home,personal,school,work")
                .OldAnnotation("Npgsql:Enum:recurring", "bi_weekly,daily,monthly,none,weekly")
                .OldAnnotation("Npgsql:Enum:tag", "errands,home,personal,work");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AlterDatabase()
                .Annotation("Npgsql:Enum:recurring", "bi_weekly,daily,monthly,none,weekly")
                .Annotation("Npgsql:Enum:tag", "errands,home,personal,work")
                .OldAnnotation("Npgsql:Enum:recurring", "bi_weekly,daily,monthly,none,weekly")
                .OldAnnotation("Npgsql:Enum:tag", "errands,home,personal,school,work");
        }
    }
}
