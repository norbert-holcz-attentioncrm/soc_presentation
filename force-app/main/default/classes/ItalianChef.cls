/**
 * Created by norbe on 2025. 09. 08..
 */

public class ItalianChef implements IChef {
    public String cuisineType() { return 'Italian'; }

    public void handleOrder(Order order, IWaiter callerWaiter) {
        System.debug('ItalianChef: handling order for table ' + order.tableId);
        // egyszerű: végigmegyünk a vendégeken és "elkészítjük" a meal-t
        for (Guest g : order.orderByGuest.keySet()) {
            Meal m = order.orderByGuest.get(g);
            // pretend to cook using ingredients - nincs valódi async
            System.debug('ItalianChef: cooking ' + m.name + ' for ' + g.name);
            // notify waiter that meal is ready
            callerWaiter.onMealReady(new Table(order.tableId, new List<Guest>{g}), g, m);
        }
        // jelzés: teljes rendelések feldolgozva (de a waiter számolhatja, hogy az asztalnál mennyi készült)
        order.isCompleted = true;
        callerWaiter.onAllMealsReady(order);
    }
}