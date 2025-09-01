/**
 * Created by norbe on 2025. 09. 01..
 */

public with sharing class Chef {
    public static List<Meal> cookMeals(List<Order> orderList) {
        List<Meal> result = new List<Meal>();
        for (Order o : orderList) {
            for (Meal m : o.meals) {
                System.debug('Cooking meal: ' + m.name);
                result.add(m);
            }
        }
        return result;
    }
}