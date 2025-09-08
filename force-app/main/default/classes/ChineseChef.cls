/**
 * Created by norbe on 2025. 09. 08..
 */

public class ChineseChef implements IChef {
    public String cuisineType() { return 'Chinese'; }

    public void handleOrder(Order order, IWaiter callerWaiter) {
        System.debug('ChineseChef: handling order for table ' + order.tableId);
        for (Guest g : order.orderByGuest.keySet()) {
            Meal m = order.orderByGuest.get(g);
            System.debug('ChineseChef: stir-frying ' + m.name + ' for ' + g.name);
            callerWaiter.onMealReady(new Table(order.tableId, new List<Guest>{g}), g, m);
        }
        order.isCompleted = true;
        callerWaiter.onAllMealsReady(order);
    }
}