using System.ComponentModel.DataAnnotations.Schema;

namespace FitVerse.Models;

[Table("UserProgress")]
public class UserProgress
{
    public int Id { get; set; }
    public int? UserId { get; set; }
    public decimal? CurrentWeight { get; set; }
    public decimal? GoalWeight { get; set; }
    public int WorkoutStreak { get; set; } = 0;
    public int CaloriesBurnedThisWeek { get; set; } = 0;
    public DateTime ProgressDate { get; set; } = DateTime.UtcNow;
    public string? Notes { get; set; }
}


