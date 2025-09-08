/**
 * Created by norbe on 2025. 09. 08..
 */

public abstract class AbstractWaiter implements IWaiter {
    // minden pincérnek saját állapota: asztal -> rendelés -> készült count
    private static Integer counter = 0;
    protected Map<String, Order> activeOrders = new Map<String, Order>();
    protected Map<String, Integer> servedCounts = new Map<String, Integer>();
    protected List<IChef> chefs;


    // Template method pattern: végleges lépések sorrendje
    public Table seatGuests(List<Guest> guests) {
        Table t = doSeatGuests(guests);
        counter++;
        System.debug(this.getName() + ' seated ' + guests.size() + ' guest(s) at table ' + t.tableId);
        return t;
    }

    public Order takeOrder(Table table) {
        Order order = new Order(table.tableId);
        // collect each guest's desired meal
        for (Guest g : table.guests) {
            order.add(g, g.desiredMeal);
        }
        // store local state
        activeOrders.put(table.tableId, order);
        servedCounts.put(table.tableId, 0);
        System.debug(getName() + ' took order for table ' + table.tableId + ' items=' + order.totalItems());

        // notify chef(s) - concrete implementation decides how
        notifyChefs(order);
        return order;
    }

    protected virtual void notifyChefs(Order order) {
        for (IChef chef : chefs) {
            // gyűjtsük össze csak azokat a vendég-meal párokat, ami az ő specialitása
            Order chefOrder = new Order(order.tableId);
            for (Guest g : order.orderByGuest.keySet()) {
                Meal m = order.orderByGuest.get(g);
                if (m.cuisineType == chef.cuisineType()) { // vagy más mapping logika
                    chefOrder.add(g, m);
                }
            }
            if (!chefOrder.orderByGuest.isEmpty()) {
                chef.handleOrder(chefOrder, this);
            }
        }
    }

    public void onMealReady(Table table, Guest guest, Meal meal) {
        // alap: növeljük a served count és hívjuk a serve lépést
        Integer served = servedCounts.containsKey(table.tableId) ? servedCounts.get(table.tableId) : 0;
        served++;
        servedCounts.put(table.tableId, served);
        doServeGuest(table, guest, meal);

        // Ha a served == összes rendelés, akkor trigger onAllMealsReady (ha még nem történt)
        Order ord = activeOrders.get(table.tableId);
        if (ord != null && served >= ord.totalItems()) {
            ord.isCompleted = true;
            onAllMealsReady(ord);
        }
    }

    public void onAllMealsReady(Order order) {
        // alap implementáció: szervírozott mind => finalize
        System.debug(AbstractWaiter.class.getName() + ' recognizes all meals ready for table ' + order.tableId);
        finalizeService(order);
    }


    protected Integer getCounter(){
        return counter;
    }

    // --- abstract/override points for concrete waiters ---
    protected abstract Table doSeatGuests(List<Guest> guests);
    protected abstract void doServeGuest(Table table, Guest guest, Meal meal);
    protected abstract void finalizeService(Order order);
    protected abstract String getName();
}