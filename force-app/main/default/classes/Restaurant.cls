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

    // run: orchestratorként működik
    public void run(List<Guest> guests) {
        System.debug('Restaurant opens soon!');
        procurement.initializeInventory();
        System.debug('Restaurant opens soon! Procurement filled up inventory with ' + procurement.getInventory().size() + ' items');

        // ültetés: több asztalt is kaphatunk
        List<Table> tables = waiter.seatGuests(guests);

        // asztalonként rendelésfelvétel és séf értesítés
        for (Table t : tables) {
            Order order = waiter.takeOrder(t);
            waiter.notifyChefs(order, chefs);
            // a felszolgálás a waiter.onMealReady-ban történik, amikor minden kész
        }
    }

    public IProcurement getProcurement() { return procurement; }
    public IWaiter getWaiter() { return waiter; }
    public List<IChef> getChefs() { return chefs; }
}
