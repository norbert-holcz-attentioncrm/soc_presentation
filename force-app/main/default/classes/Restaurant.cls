/**
 * Monolithic Restaurant - all logic in one place
 */

public class Restaurant {
    private static List<Table> tables;
    private static List<Guest> guests;
    private static List<Ingredient> ingredients;
    private static List<Order> orders;

    public static void doEverything() {
        System.debug('--- Opening the Restaurant ---');

        // 1. procure all ingredients
        ingredients = procureIngredients();
        System.debug('Ingredients procured: ' + ingredients);

        // 2. seat the guests
        guests = seatGuests();
        System.debug('Guests seated: ' + guests);

        // 3. take orders
        orders = takeOrders(guests);
        System.debug('Orders taken: ' + orders);

        // 4. cook meals
        List<Meal> cookedMeals = cookMeals(orders);
        System.debug('Meals cooked: ' + cookedMeals);

        // 5. serve meals
        serveMeals(guests, cookedMeals);
        System.debug('Meals served!');
    }

    private static List<Ingredient> procureIngredients() {
        return new List<Ingredient>{
                new Ingredient('beans'),
                new Ingredient('corn'),
                new Ingredient('chili'),
                new Ingredient('beef')
        };
    }

    private static List<Guest> seatGuests() {
        tables = new List<Table>{
                new Table('T1', 4),
                new Table('T2', 2)
        };

        List<Guest> result = new List<Guest>{
                new Guest('G1', tables[0].id),
                new Guest('G2', tables[0].id),
                new Guest('G3', tables[1].id)
        };
        return result;
    }

    private static List<Order> takeOrders(List<Guest> guestList) {
        List<Order> result = new List<Order>();

        for (Guest g : guestList) {
            List<Meal> meals = new List<Meal>{
                    new Meal('Chili con carne', new List<Ingredient>{
                            new Ingredient('beans'),
                            new Ingredient('chili'),
                            new Ingredient('beef')
                    })
            };
            g.order = new Order('O-' + g.id, meals);
            result.add(g.order);
        }
        return result;
    }

    private static List<Meal> cookMeals(List<Order> orderList) {
        List<Meal> result = new List<Meal>();
        for (Order o : orderList) {
            for (Meal m : o.meals) {
                System.debug('Cooking meal: ' + m.name);
                result.add(m);
            }
        }
        return result;
    }

    private static void serveMeals(List<Guest> guestList, List<Meal> meals) {
        for (Guest g : guestList) {
            System.debug('Serving ' + g.order.meals + ' to Guest ' + g.id
                    + ' at Table ' + g.tableId);
        }
    }
}

