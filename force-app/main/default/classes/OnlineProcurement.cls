/**
 * Created by norbe on 2025. 09. 08..
 */

public class OnlineProcurement implements IProcurement {
    private List<Ingredient> inventory = new List<Ingredient>();

    public void initializeInventory() {
        inventory.clear();
        inventory.add(new Ingredient('Noodles'));
        inventory.add(new Ingredient('Chili'));
        inventory.add(new Ingredient('Garlic'));
        inventory.add(new Ingredient('Olive Oil'));
        System.debug('OnlineProcurement: fetched online supplier list with ' + inventory.size() + ' items.');
    }

    public List<Ingredient> getInventory() {
        return new List<Ingredient>(inventory);
    }
}