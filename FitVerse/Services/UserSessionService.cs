using System.Collections.Concurrent;
using System.Linq;
using FitVerse.Models;

namespace FitVerse.Services;

public class UserSessionService
{
    private ConcurrentDictionary<string, object> _properties = new();

    public void SetProperty(string key, object value)
    {
        _properties[key] = value;
    }

    public T? GetProperty<T>(string key)
    {
        if (_properties.ContainsKey(key))
        {
            return (T?)_properties[key];
        }
        return default(T);
    }

    public bool ContainsKey(string key)
    {
        return _properties.ContainsKey(key);
    }

    public void Clear()
    {
        _properties.Clear();
    }

    public bool IsLoggedIn()
    {
        return _properties.ContainsKey("IsLoggedIn") && 
               _properties["IsLoggedIn"] is bool loggedIn && 
               loggedIn;
    }

    public bool IsAdmin()
    {
        return _properties.ContainsKey("IsAdmin") && 
               _properties["IsAdmin"] is bool isAdmin && 
               isAdmin;
    }

    public string? GetLoggedInUser()
    {
        if (IsLoggedIn())
        {
            return GetProperty<string>("FullName") ?? GetProperty<string>("Username") ?? GetProperty<string>("Email");
        }
        return null;
    }

    public List<User> GetAllUsers()
    {
        var users = new List<User>();
        
        // Get all registered users from the "AllUsers" list
        if (_properties.ContainsKey("AllUsers"))
        {
            var allUsers = GetProperty<List<User>>("AllUsers");
            if (allUsers != null)
            {
                users.AddRange(allUsers);
            }
        }
        
        // Also include the current user if they're registered
        if (_properties.ContainsKey("FullName") && _properties.ContainsKey("Email"))
        {
            var currentUser = new User
            {
                FullName = _properties["FullName"]?.ToString() ?? "",
                Username = _properties["Username"]?.ToString() ?? "",
                Email = _properties["Email"]?.ToString() ?? ""
            };
            
            // Only add if not already in the list
            if (!users.Any(u => u.Email.Equals(currentUser.Email, StringComparison.OrdinalIgnoreCase)))
            {
                users.Add(currentUser);
            }
        }
        
        return users;
    }

    public void AddUser(User user)
    {
        var users = GetAllUsers();
        if (!users.Any(u => u.Email.Equals(user.Email, StringComparison.OrdinalIgnoreCase)))
        {
            users.Add(user);
            SetProperty("AllUsers", users);
        }
    }

    public List<Workout> GetAllWorkouts()
    {
        if (_properties.ContainsKey("AllWorkouts"))
        {
            var workouts = GetProperty<List<Workout>>("AllWorkouts");
            if (workouts != null && workouts.Any())
            {
                return workouts;
            }
        }
        
        // Initialize with default workouts if none exist
        InitializeDefaultWorkouts();
        return GetProperty<List<Workout>>("AllWorkouts") ?? new List<Workout>();
    }
    
    private void InitializeDefaultWorkouts()
    {
        var workouts = new List<Workout>
        {
            new Workout
            {
                Name = "Full Body Strength",
                Description = "Push-ups (3x10), Squats (3x15), Plank (3x30s), Lunges (3x10 each leg). Perfect for building overall strength and endurance."
            },
            new Workout
            {
                Name = "Cardio Blast",
                Description = "Jumping jacks (3x20), High knees (3x30s), Burpees (3x10), Mountain climbers (3x20). Great for burning calories and improving cardiovascular health."
            }
        };
        SetProperty("AllWorkouts", workouts);
    }

    public void AddWorkout(Workout workout)
    {
        var workouts = GetAllWorkouts();
        workouts.Add(workout);
        SetProperty("AllWorkouts", workouts);
    }

    public List<DietPlan> GetAllDietPlans()
    {
        if (_properties.ContainsKey("AllDietPlans"))
        {
            var dietPlans = GetProperty<List<DietPlan>>("AllDietPlans");
            if (dietPlans != null && dietPlans.Any())
            {
                return dietPlans;
            }
        }
        
        // Initialize with default diet plans if none exist
        InitializeDefaultDietPlans();
        return GetProperty<List<DietPlan>>("AllDietPlans") ?? new List<DietPlan>();
    }
    
    private void InitializeDefaultDietPlans()
    {
        var dietPlans = new List<DietPlan>
        {
            new DietPlan
            {
                Name = "Weight Loss Plan",
                Description = "Breakfast: Oatmeal with berries and a boiled egg. Lunch: Grilled chicken salad with mixed vegetables. Dinner: Baked fish with steamed broccoli and quinoa. Snacks: Greek yogurt, almonds, or apple slices. Focus on portion control and staying hydrated."
            },
            new DietPlan
            {
                Name = "Muscle Gain Plan",
                Description = "Breakfast: Scrambled eggs with whole grain toast and avocado. Lunch: Brown rice with grilled salmon and roasted vegetables. Dinner: Lean chicken breast with sweet potato and green beans. Snacks: Protein shake, cottage cheese, or trail mix. Aim for high protein intake throughout the day."
            }
        };
        SetProperty("AllDietPlans", dietPlans);
    }

    public void AddDietPlan(DietPlan dietPlan)
    {
        var dietPlans = GetAllDietPlans();
        dietPlans.Add(dietPlan);
        SetProperty("AllDietPlans", dietPlans);
    }
}

public class User
{
    public string FullName { get; set; } = "";
    public string Username { get; set; } = "";
    public string Email { get; set; } = "";
}

