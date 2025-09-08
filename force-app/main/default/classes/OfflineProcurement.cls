/**
 * Created by norbe on 2025. 09. 08..
 */

public class OfflineProcurement implements IProcurement {
    private List<Ingredient> inventory = new List<Ingredient>();

    public void initializeInventory() {
        // egyszerű demo: feltöltünk alapanyagokkal
        inventory.clear();
        inventory.add(new Ingredient('Tomato'));
        inventory.add(new Ingredient('Basil'));
        inventory.add(new Ingredient('Cheese'));
        inventory.add(new Ingredient('Rice'));
        inventory.add(new Ingredient('Soy Sauce'));
        System.debug('OfflineProcurement: inventory initialized with ' + inventory.size() + ' items.');
    }

    public List<Ingredient> getInventory() {
        return new List<Ingredient>(inventory);
    }
}