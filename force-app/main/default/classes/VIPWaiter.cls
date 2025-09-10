/**
 * Created by norbe on 2025. 09. 08..
 */

public class VIPWaiter extends AbstractWaiter {
    public override String getName(){ return 'VIPWaiter'; }

    // VIP pincér például extra üzenetet küld üléskor
    public override List<Table> seatGuests(List<Guest> guests) {
        System.debug(getName() + ' welcomes VIP guests.');
        return super.seatGuests(guests);
    }

    // VIP pincér talán másképp szolgál (itt demo célból felülírjuk onMealReady-ot)
    public override void onMealReady(Table table, Meal meal, Guest guest) {
        super.onMealReady(table, meal, guest);
        // VIP példaüzenet amikor kész egy étel
        System.debug(getName() + ' notices a VIP-style plating for ' + guest.name + ' (' + meal.name + ').');
    }
}