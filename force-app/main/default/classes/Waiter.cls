/**
 * Created by norbe on 2025. 09. 01..
 */

public with sharing class Waiter {
    public static void seatGuest(Guest guest, List<Table> tables) {
        // seat guest to first free table
        for (Table t : tables) {
            if (t.isFree()) {
                guest.tableId = t.id;
                t.occupy(guest);
                System.debug('Guest ' + guest.id + ' seated to table ' + t.id );
                break;
            }
        }
    }

    public static List<Order> takeOrders(List<Guest> guests) {
        List<Order> orders = new List<Order>();
        for (Guest guest : guests) {
            Order order = new Order('Some Meal for ' + guest.Id);
            orders.add(order);
            guest.orderId = order.id;
        }

        for (Guest guest : guests) {

        }

        return orders;
    }

    public static void serveMeal(String tableId, Meal m) {
        System.debug('Serving ' + m.name + ' to table: ' + tableId);
    }
}