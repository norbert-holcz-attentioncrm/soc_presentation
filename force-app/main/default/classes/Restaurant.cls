/**
 * Static Dependency
 */

public class Restaurant {
    private final List<Table> tables;
    private final List<Guest> guests;
    private final Map<String, List<Order>> ordersByTableId;
    private final List<Ingredient> ingredients;

    public Restaurant(List<Table> tables, List<Guest> guests) {
        this.tables = tables;
        this.guests = guests;
        this.ordersByTableId  = new Map<String, List<Order>>();
        this.ingredients = new List<Ingredient>();
    }

    public void doEverything() {
        // 1. Alapanyagok beszerzése
        this.ingredients.addAll(Procurement.procureIngredients());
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