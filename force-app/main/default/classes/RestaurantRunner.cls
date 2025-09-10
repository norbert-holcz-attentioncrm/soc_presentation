/**
 * Created by norbe on 2025. 09. 09..
 */

public with sharing class RestaurantRunner {
    public static void run(String procurementType, String waiterType, List<String> chefTypes){
        IProcurement procurement = RestaurantRegistry.getProcurement(procurementType);
        IWaiter waiter = RestaurantRegistry.getWaiter(waiterType);
        List<IChef> chefs = RestaurantRegistry.getChefs(chefTypes);

        Restaurant restaurant = new Restaurant(procurement, waiter, chefs);
        restaurant.run(new List<Guest>{
                new Guest('Béla', 'Italian', 'Pizza'),
                new Guest('Eszti','Chinese', 'Fried Egg'),
                new Guest('Sanyi', 'Italian', 'Lasagne')
        });
    }
}