/**
 * Created by norbe on 2025. 09. 01..
 */

public class Table {
    public String tableId { get; private set; }
    public List<Guest> guests { get; private set; }

    public Table(String tableId, List<Guest> guests) {
        this.tableId = tableId;
        this.guests = new List<Guest>();
        if (guests != null) {
            for (Guest g : guests) this.guests.add(g);
        }
    }
}