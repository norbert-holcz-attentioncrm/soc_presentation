/**
 * Created by norbe on 2025. 09. 08..
 */


public abstract class AbstractWaiter implements IWaiter {
    // tároljuk az elvárt rendelésszámot és a kész ételeket tálaláshoz
    protected Map<Integer, Integer> expectedCountByTable = new Map<Integer, Integer>();
    protected Map<Integer, List<MealForGuest>> readyMealsByTable = new Map<Integer, List<MealForGuest>>();

    // helper struktúra
    public class MealForGuest {
        public Meal meal;
        public Guest guest;
        public MealForGuest(Meal m, Guest g) {
            this.meal = m; this.guest = g;
        }
    }

// Alapértelmezett ültetés: max 2 fő per asztal
    public virtual List<Table> seatGuests(List<Guest> guests) {
        System.debug(getName() + ' is seated the guests.');
        List<Table> tables = new List<Table>();
        Integer tableNo = 1;
        Integer idx = 0;
        while (idx < guests.size()) {
            Table t = new Table(tableNo);
            for (Integer i = 0; i < 2 && idx < guests.size(); i++) {
                t.guests.add(guests[idx]);
                idx++;
            }
            System.debug('Guests ' + getGuestNames(t.guests) + ' are seated to table number ' + t.getName());
            tables.add(t);
            tableNo++;
        }
        return tables;
    }

// alapértelmezett rendelésfelvétel: végigmegy az asztal vendégein
    public virtual Order takeOrder(Table table) {
        System.debug(getName() + ' is taking orders from Table ' + table.getName());
        Order order = new Order(table);
        for (Guest g : table.guests) {
            System.debug(g.name + ' ordered a(n) ' + g.cuisineType + ' ' + g.desiredMeal);
            order.addItem(new OrderItem(g));
        }
        // beállítjuk a várható darabszámot, hogy tudjuk mikor kell felszolgálni
        expectedCountByTable.put(table.tableNumber, table.guests.size());
        readyMealsByTable.put(table.tableNumber, new List<MealForGuest>());
        return order;
    }

// A pincér értesíti a szakácsokat: alap esetben delegálja a főzési kérést a megfelelő séfnek
    public virtual void notifyChefs(Order order, List<IChef> chefs) {
        // minden rendelési tételhez keressük a megfelelő séfet a chefs listában
        for (OrderItem it : order.items) {
            IChef chef = findChefForCuisine(it.cuisineType, chefs);
            if (chef == null) {
                System.debug('No chef found for cuisine: ' + it.cuisineType + ' — order for ' + it.guest.name + ' cannot be cooked.');
                continue;
            }
            // értesítjük (szinkron hívás, de a séf majd callbackkel jelzi készüléskor)
            chef.cook(it, this, order.table);
        }
    }

// séf hívja ezt, amikor kész egy étellel
    public virtual void onMealReady(Table table, Meal meal, Guest guest) {
        // gyűjtjük a kész ételeket
        List<MealForGuest> readyList = readyMealsByTable.get(table.tableNumber);
        if (readyList == null) {
            readyList = new List<MealForGuest>();
            readyMealsByTable.put(table.tableNumber, readyList);
        }
        readyList.add(new MealForGuest(meal, guest));

        Integer expected = expectedCountByTable.get(table.tableNumber);
        Integer readyCount = readyList.size();

        // csak akkor szolgál fel, ha minden rendelés kész az asztalnál
        if (readyCount == expected) {
            for (MealForGuest mg : readyList) {
                System.debug('All orders are ready for Table ' + table.getName() + ', ' + getName() +
                        ' serves the meals: A(n) ' + mg.meal.name + ' for ' + mg.guest.name);
            }
            // cleanup
            expectedCountByTable.remove(table.tableNumber);
            readyMealsByTable.remove(table.tableNumber);
        }
    }

// segédfüggvények
    protected IChef findChefForCuisine(String cuisine, List<IChef> chefs) {
        for (IChef c : chefs) {
            if (c instanceof ItalianChef && cuisine == 'Italian') return c;
            if (c instanceof ChineseChef && cuisine == 'Chinese') return c;
        }
        return null;
    }

    protected String getGuestNames(List<Guest> gs) {
        List<String> names = new List<String>();
        for (Guest g : gs) names.add(g.name);
        return String.join(names, ', ');
    }

// getName marad a gyerek osztályra: abstract
    public abstract String getName();
}