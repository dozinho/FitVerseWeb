using FitVerse.Models;
using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore;

namespace FitVerse.Data
{
    public class ApplicationDbContext(DbContextOptions<ApplicationDbContext> options) : IdentityDbContext<ApplicationUser>(options)
    {
        public DbSet<AppUser> AppUsers { get; set; }
        public DbSet<Workout> Workouts { get; set; }
        public DbSet<DietPlan> DietPlans { get; set; }
        public DbSet<UserProgress> UserProgress { get; set; }
    }
}
