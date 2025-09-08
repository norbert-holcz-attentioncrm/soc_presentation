/**
 * Static Dependency
 */

public class Restaurant {
    private IProcurement procurement;
    private IWaiter waiter;
    private List<IChef> chefs;

    // constructor DI
    public Restaurant(IProcurement procurement, IWaiter waiter, List<IChef> chefs) {
        this.procurement = procurement;
        this.waiter = waiter;
        this.chefs = chefs == null ? new List<IChef>() : new List<IChef>(chefs);
    }

    public void open() {
        System.debug('Restaurant opening: initializing procurement...');
        this.procurement.initializeInventory();
        System.debug('Restaurant opened with inventory size: ' + this.procurement.getInventory().size());
    }

    // Vendégek érkeznek - belépési pont
    public void guestsArrive(List<Guest> guests) {
        System.debug('Guests arriving: ' + (guests == null ? 0 : guests.size()));
        Table t = waiter.seatGuests(guests);
        // waiter's implementation will handle seating
        Order order = waiter.takeOrder(t);
        // waiter.notifyChefs belül meghívja a chefs-t — minden chef megkapja az ordert a waiter implementáción keresztül
    }
}