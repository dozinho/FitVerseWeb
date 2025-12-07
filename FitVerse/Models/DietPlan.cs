using System.ComponentModel.DataAnnotations.Schema;

namespace FitVerse.Models;

[Table("DietPlans")]
public class DietPlan
{
    public int Id { get; set; }
    public int? UserId { get; set; } // NULL = admin/global, Non-NULL = personal
    public string Name { get; set; } = "";
    public string Description { get; set; } = "";
    public string PlanType { get; set; } = "Maintenance";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;
}

