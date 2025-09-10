/**
 * Created by norbe on 2025. 09. 01..
 */

public class Table {
    public Integer tableNumber;
    public List<Guest> guests;
    public Table(Integer tableNumber){
        this.tableNumber = tableNumber;
        this.guests = new List<Guest>();
    }
    public String getName(){ return String.valueOf(tableNumber); }
}