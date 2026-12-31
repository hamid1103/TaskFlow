using System.Collections.Generic;
using Microsoft.EntityFrameworkCore.Migrations;
using TaskFlowBackend.Models;

#nullable disable

namespace TaskFlowBackend.Migrations
{
    /// <inheritdoc />
    public partial class TaskTags : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AlterDatabase()
                .Annotation("Npgsql:Enum:recurring", "bi_weekly,daily,monthly,none,weekly")
                .Annotation("Npgsql:Enum:tag", "errands,home,personal,work")
                .OldAnnotation("Npgsql:Enum:recurring", "bi_weekly,daily,monthly,none,weekly");

            migrationBuilder.AddColumn<List<TaskTag>>(
                name: "Tags",
                table: "Tasks",
                type: "tag[]",
                nullable: false,
                defaultValueSql: "'{}'");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "Tags",
                table: "Tasks");

            migrationBuilder.AlterDatabase()
                .Annotation("Npgsql:Enum:recurring", "bi_weekly,daily,monthly,none,weekly")
                .OldAnnotation("Npgsql:Enum:recurring", "bi_weekly,daily,monthly,none,weekly")
                .OldAnnotation("Npgsql:Enum:tag", "errands,home,personal,work");
        }
    }
}
