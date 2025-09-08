/**
 * Created by norbe on 2025. 09. 01..
 */

public class Guest {
    private static Integer latestGuestIdCounter = 1;

    public String guestId { get; private set; }
    public String name { get; private set; }
    public Meal desiredMeal { get; private set; }

    public Guest(String name, Meal meal) {
        this.guestId = 'G-' + latestGuestIdCounter++;
        this.name = name;
        this.desiredMeal = meal;
    }
}