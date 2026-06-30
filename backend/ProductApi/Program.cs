using Microsoft.EntityFrameworkCore;
using ProductApi.Data;
using ProductApi.Services;

var builder = WebApplication.CreateBuilder(args);

// บังคับให้ฟังเฉพาะ HTTP บน localhost:5000
builder.WebHost.ConfigureKestrel(options =>
{
    options.ListenLocalhost(5000);
});

// Add services to the container.
builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

// โหลด Database Config
builder.Configuration.AddJsonFile(
    "appsettings.Database.json",
    optional: true,
    reloadOnChange: true);

// อ่านว่าจะใช้ Database หรือ In-Memory
var useDatabase = builder.Configuration.GetValue<bool>("UseDatabase");

if (useDatabase)
{
    builder.Services.AddDbContext<AppDbContext>(options =>
        options.UseSqlServer(
            builder.Configuration.GetConnectionString("DefaultConnection")));

    // Product
    builder.Services.AddScoped<IProductService, ProductDbService>();

    // Appuser
    builder.Services.AddScoped<IAppuserService, AppuserService>();
    builder.Services.AddScoped<AppuserDbService>();
}
else
{
    // Product In-Memory
    builder.Services.AddSingleton<IProductService, ProductService>();

    // Appuser
    builder.Services.AddScoped<IAppuserService, AppuserService>();
    builder.Services.AddScoped<AppuserDbService>();
}

// CORS สำหรับ Angular
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAngularApp", policy =>
    {
        policy.WithOrigins("http://localhost:4200")
              .AllowAnyHeader()
              .AllowAnyMethod();
    });
});

var app = builder.Build();

// Configure pipeline
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseCors("AllowAngularApp");

app.UseAuthorization();

app.MapControllers();

app.Run();