/**
 * Created by norbe on 2025. 09. 08..
 */

public interface IWaiter {
    List<Table> seatGuests(List<Guest> guests);
    Order takeOrder(Table table);
    // notifyChefs: pincér értesíti a szakácsokat (DI: chefs listát paraméterként kapja)
    void notifyChefs(Order order, List<IChef> chefs);
    // séf hívja ezt, amikor kész egy étellel
    void onMealReady(Table table, Meal meal, Guest guest);
    String getName();
}