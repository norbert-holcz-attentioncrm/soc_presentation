/**
 * Created by norbe on 2025. 09. 08..
 */

public class OnlineProcurement implements IProcurement {
    private List<String> inventory = new List<String>();
    public void initializeInventory(){
        // egyszerű demo készletfeltöltés
        inventory = new List<String>{'Tomato','Flour','Cheese','Egg','Rice','Soy Sauce','Beef','Pasta'};
        System.debug('Procurement filled up inventory with ' + inventory.size() + ' items');
    }
    public List<String> getInventory(){ return inventory; }
}