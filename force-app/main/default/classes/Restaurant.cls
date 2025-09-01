/**
 * Static Dependency
 */

public class Restaurant {
    private List<Table> tables;
    private List<Guest> guests;
    private List<Ingredient> ingredients;
    private Map<String, List<Order>> ordersByTableId = new Map<String, List<Order>>();

    public Restaurant(List<Table> tables, List<Guest> guests) {
        this.tables = tables;
        this.guests = guests;
    }

    public void doEverything() {
        // 1. Alapanyagok beszerzése
        this.ingredients = Procurement.procureIngredients();
        System.debug('ingredients procured: ' + ingredients);

        // 2. Vendégek ültetése
        for (Guest g : guests) {
            Waiter.seatGuest(g, tables);
        }
        System.debug('tables after seated: ' + JSON.serializePretty(tables));

        // 3. Rendelések felvétele
        for (Table t : tables) {
            List<Order> orders = Waiter.takeOrders(guests);
            ordersByTableId.put(t.id, orders);
        }

        // 4. Főzés és felszolgálás
        for (String tableId : ordersByTableId.keySet()) {
            List<Order> orders = ordersByTableId.get(tableId);
            List<Meal> cookedMeals = Chef.cookMeals(orders);
            for (Meal m : cookedMeals) {
                Waiter.serveMeal(tableId, m);
            }
        }
    }
}


