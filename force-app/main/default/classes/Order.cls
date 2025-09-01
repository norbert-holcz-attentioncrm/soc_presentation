/**
 * Created by norbe on 2025. 09. 01..
 */

public class Order {
    public String id;
    public List<Meal> meals;

    public Order(String id, List<Meal> meals) {
        this.id = id;
        this.meals = meals;
    }
}