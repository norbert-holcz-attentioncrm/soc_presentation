/**
 * Created by norbe on 2025. 09. 01..
 */

public class Order {
    private static Integer latestId = 0;
    public String id;
    public List<Meal> meals = new List<Meal>();

    public Order(String mealName) {
        this.id = 'O' + latestId;
        latestId++;
        meals.add(new Meal(mealName));
    }
}