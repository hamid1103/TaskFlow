using System.IdentityModel.Tokens.Jwt;
using System.Text;
using System.Text.Json;
using System.Text.Json.Serialization;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Authorization;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using Microsoft.OpenApi;
using TaskFlowBackend.Data;
using TaskFlowBackend.Models;
using Scalar.AspNetCore;
using TaskFlowBackend.Repositories.TaskRepository;
using TaskFlowBackend.Repositories.UserRepository;
using TaskFlowBackend.Services;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
// Learn more about configuring OpenAPI at https://aka.ms/aspnet/openapi
builder.Services.AddOpenApi(options =>
{
    //3.0 instead of the default 3.1: openapi-generator (Dart) handles 3.0 best
    options.OpenApiVersion = OpenApiSpecVersion.OpenApi3_0;
    //Say enums are strings, so generators make a real Dart enum instead of dynamic
    options.AddSchemaTransformer((schema, context, _) =>
    {
        if (context.JsonTypeInfo.Type.IsEnum)
        {
            schema.Type = JsonSchemaType.String;
        }
        return Task.CompletedTask;
    });
    //Declare the JWT login, so generated clients know how to send the token
    options.AddDocumentTransformer((document, _, _) =>
    {
        document.AddComponent(JwtBearerDefaults.AuthenticationScheme, new OpenApiSecurityScheme
        {
            Type = SecuritySchemeType.Http,
            Scheme = "bearer",
            BearerFormat = "JWT"
        });
        return Task.CompletedTask;
    });
    //Only the [Authorize] routes need the token, not login/register/refresh
    options.AddOperationTransformer((operation, context, _) =>
    {
        var metadata = context.Description.ActionDescriptor.EndpointMetadata;
        if (metadata.OfType<IAuthorizeData>().Any() && !metadata.OfType<IAllowAnonymous>().Any())
        {
            operation.Security =
            [
                new OpenApiSecurityRequirement
                {
                    [new OpenApiSecuritySchemeReference(JwtBearerDefaults.AuthenticationScheme, context.Document)] = []
                }
            ];
        }
        return Task.CompletedTask;
    });
});

//One JSON setup for both the controllers (MVC options) and the OpenAPI document (HTTP options):
//the OpenAPI generator only reads the HTTP options, so without this the spec shows enums as integers
static void ConfigureJson(JsonSerializerOptions options)
{
    //Accept and return enums as strings ("Daily") instead of only numbers (2)
    options.Converters.Add(new JsonStringEnumConverter());
    //Numbers are only numbers: no "5" accepted for an int, so the spec says plain "integer"
    options.NumberHandling = JsonNumberHandling.Strict;
}
builder.Services.AddControllers()
    .AddJsonOptions(options => ConfigureJson(options.JsonSerializerOptions));
builder.Services.ConfigureHttpJsonOptions(options => ConfigureJson(options.SerializerOptions));

//Define secret vars
//var predictionApiKey = builder.Configuration.GetValue<string>("PredictionKey");
var postgresApiKey = builder.Configuration.GetValue<string>("PostgresApiKey");
var Key = Encoding.UTF8.GetBytes(builder.Configuration["Key"]);

//Adding DBContexts
builder.Services.AddDbContext<TaskContext>(options =>
{
    options.UseNpgsql(postgresApiKey,
        o =>
        {
            o.MapEnum<RecurringType>("recurring");
            o.MapEnum<TaskTag>("tag");
        });
});

//Adding repositories/services
//builder.Services.AddScoped<IDataRepository, DataDbContextRepository>();
//builder.Services.AddScoped<AfvalMonitoring.Services.AfvalService>();

builder.Services.AddScoped<ITaskRepository, TaskContextTaskRepository>();
builder.Services.AddScoped<IUserRepository, TaskContextUserRepository>();
builder.Services.AddScoped<AuthService>();

var jwtSettings = builder.Configuration.GetSection("Jwt");


builder.Services.AddAuthentication(options =>
    {
        options.DefaultAuthenticateScheme = JwtBearerDefaults.AuthenticationScheme;
        options.DefaultChallengeScheme = JwtBearerDefaults.AuthenticationScheme;
    })
    .AddJwtBearer(options =>
    {
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            ValidIssuer = jwtSettings["Issuer"],
            ValidAudience = jwtSettings["Audience"],
            IssuerSigningKey = new SymmetricSecurityKey(Key),
            NameClaimType = JwtRegisteredClaimNames.Name
        };
    });

var app = builder.Build();

// Configure the HTTP request pipeline.

app.MapOpenApi();
app.MapScalarApiReference("/docs");

app.UseHttpsRedirection();

app.MapGet("/", () => "Hello World!");

app.UseHttpsRedirection();
app.UseAuthentication();
app.UseAuthorization();
app.MapStaticAssets();
app.MapControllers();



app.Run();
