/**
 * Created by norbe on 2025. 09. 01..
 */

public class Guest {
    public String id;
    public String tableId;
    public Order order;

    public Guest(String id, String tableId) {
        this.id = id;
        this.tableId = tableId;
    }
}