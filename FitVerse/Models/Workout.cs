using System.ComponentModel.DataAnnotations.Schema;

namespace FitVerse.Models;

[Table("Workouts")]
public class Workout
{
    public int Id { get; set; }
    public int? UserId { get; set; } // NULL = admin/global, Non-NULL = personal
    public string Name { get; set; } = "";
    public string Description { get; set; } = "";
    public string DifficultyLevel { get; set; } = "Beginner";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;
}

