/**
 * Created by norbe on 2025. 09. 08..
 */

@IsTest
private class RestaurantDemoTest {
    @IsTest
    static void demoFullFlow() {
        // előkészítő: chefs és procurement
        IChef italian = new ItalianChef();
        IChef chinese = new ChineseChef();
        List<IChef> chefs = new List<IChef>{italian, chinese};

        // procurement implementáció
        IProcurement procurement = new OfflineProcurement();

        // waiter (normal demo) - DI: adunk egy chef listát a pincérnek
        IWaiter waiter = new NormalWaiter(chefs);

        // DI: Restaurant
        Restaurant r = new Restaurant(procurement, waiter, chefs);
        r.open();

        // Vendégek jönnek: készítsünk 2 vendéget különböző ételekkel
        Meal pizza = new Meal('Italian', 'Pizza Margherita', new List<Ingredient>{ new Ingredient('Tomato'), new Ingredient('Cheese'), new Ingredient('Basil') });
        Meal friedRice = new Meal('Chinese', 'Egg Fried Rice', new List<Ingredient>{ new Ingredient('Rice'), new Ingredient('Egg'), new Ingredient('Soy Sauce') });

        Guest g1 = new Guest('Anna', pizza);
        Guest g2 = new Guest('Bela', friedRice);

        List<Guest> guestsAtTable = new List<Guest>{ g1, g2 };

        // belépési pont - egy lista = egy asztal
        r.guestsArrive(guestsAtTable);

        // ellenőrzés: a logokból látszik a folyamat: procurement -> seat -> takeOrder -> chef.handle -> waiter.onMealReady -> serve -> finalize
    }
}