/**
 * Created by norbe on 2025. 09. 08..
 */

public class ItalianChef implements IChef {
    public void cook(OrderItem item, IWaiter waiter, Table table) {
        System.debug('ItalianChef got the order, starting to cook ' + item.desiredMeal);
        // "Főzés" (szinkron, demo) -> készül a Meal objektum
        Meal m = new Meal(item.desiredMeal, item.cuisineType);
        System.debug('ItalianChef is ready with the ' + m.name);
        // értesíti a pincért
        waiter.onMealReady(table, m, item.guest);
    }
}