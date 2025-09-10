/**
 * Created by norbe on 2025. 09. 08..
 */

public class ChineseChef implements IChef {
    public void cook(OrderItem item, IWaiter waiter, Table table) {
        System.debug('ChineseChef got the order, starting to cook ' + item.desiredMeal);
        Meal m = new Meal(item.desiredMeal, item.cuisineType);
        System.debug('ChineseChef is ready with the ' + m.name);
        waiter.onMealReady(table, m, item.guest);
    }
}