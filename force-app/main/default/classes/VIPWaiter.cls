/**
 * Created by norbe on 2025. 09. 08..
 */

public class VIPWaiter extends AbstractWaiter implements IWaiter{

    public VIPWaiter(List<IChef> chefs) {
        this.chefs = chefs == null ? new List<IChef>() : new List<IChef>(chefs);
    }

    protected override Table doSeatGuests(List<Guest> guests) {
        String id = 'VIP-' + String.valueOf(Datetime.now().getTime()) + '-' + Math.mod(Math.abs(Crypto.getRandomInteger()), 1000);
        // VIP ültetés extra logikával (demo)
        return new Table(id, guests);
    }

    protected override void doServeGuest(Table table, Guest guest, Meal meal) {
        System.debug('VIPWaiter elegantly serves ' + meal.name + ' to ' + guest.name + ' at table ' + table.tableId);
    }

    protected override void finalizeService(Order order) {
        System.debug('VIPWaiter: VIP service completed for table ' + order.tableId);
        activeOrders.remove(order.tableId);
        servedCounts.remove(order.tableId);
    }

    protected override String getName() {
        return VIPWaiter.class.getName();
    }
}