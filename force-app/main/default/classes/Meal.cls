/**
 * Created by norbe on 2025. 09. 01..
 */

public class Meal {
    public String name;
    public List<Ingredient> ingredients;

    public Meal(String name, List<Ingredient> ingredients) {
        this.name = name;
        this.ingredients = ingredients;
    }

    public Meal(String name) {
        this.name = name;
    }
}
