/**
 * Created by norbe on 2025. 09. 01..
 */

public class Meal {
    public String name;
    public List<Ingredient> ingredients;
    public String cuisineType;

    public Meal(String cuisineType, String name, List<Ingredient> ingredients) {
        this.name = name;
        this.cuisineType = cuisineType;
        this.ingredients = ingredients;
    }

    public Meal(String name) {
        this.name = name;
    }
}
