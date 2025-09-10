/**
 * Created by norbe on 2025. 09. 08..
 */

public interface IChef {
    // A szakács csak főz; amikor kész, értesíti a pincért
    void cook(OrderItem item, IWaiter waiter, Table table);
}