/**
 * Created by norbe on 2025. 09. 08..
 */

public class OfflineProcurement implements IProcurement {
    private List<String> inventory = new List<String>();
    public void initializeInventory(){
        inventory = new List<String>{'Local Tomato','Local Flour','Local Cheese'};
        System.debug('Procurement filled up inventory with ' + inventory.size() + ' items');
    }
    public List<String> getInventory(){ return inventory; }
}