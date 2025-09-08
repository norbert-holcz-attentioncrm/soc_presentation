/**
 * Created by norbe on 2025. 09. 08..
 */

public class NormalWaiter extends AbstractWaiter implements IWaiter{
    // Függőségek: referencia a konyhának (egy vagy több szakács)

    public NormalWaiter(List<IChef> chefs) {
        this.chefs = chefs == null ? new List<IChef>() : new List<IChef>(chefs);
    }

    protected override Table doSeatGuests(List<Guest> guests) {
        String id = 'T-' + getCounter();
        return new Table(id, guests);
    }

    protected override void doServeGuest(Table table, Guest guest, Meal meal) {
        System.debug('NormalWaiter serves ' + meal.name + ' to ' + guest.name + ' at table ' + table.tableId);
    }

    protected override void finalizeService(Order order) {
        System.debug('NormalWaiter completed service for table ' + order.tableId);
        // takarítás/állapot törlés
        activeOrders.remove(order.tableId);
        servedCounts.remove(order.tableId);
    }

    protected override String getName() {
        return NormalWaiter.class.getName();
    }

}
