/**
 * Created by norbe on 2025. 09. 01..
 */

public class Order {
    // a rendelés asztalhoz kötve, és a vendégenkénti ételek map-je
    public String tableId { get; private set; }
    public Map<Guest, Meal> orderByGuest { get; private set; }
    public Boolean isCompleted { get; set; }

    public Order(String tableId) {
        this.tableId = tableId;
        this.orderByGuest = new Map<Guest, Meal>();
        this.isCompleted = false;
    }

    public void add(Guest g, Meal m) {
        orderByGuest.put(g, m);
    }

    public Integer totalItems() {
        return orderByGuest.size();
    }
}