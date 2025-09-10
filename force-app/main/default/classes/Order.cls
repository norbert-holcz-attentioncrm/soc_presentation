/**
 * Created by norbe on 2025. 09. 01..
 */

public class Order {
    public Table table;
    public List<OrderItem> items;
    public Order(Table table){
        this.table = table;
        this.items = new List<OrderItem>();
    }
    public void addItem(OrderItem it){ items.add(it); }
}