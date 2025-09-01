/**
 * Created by norbe on 2025. 09. 01..
 */

public class Table {
    private static Integer latestId = 0;
    public String id;
    public Integer seats;
    public List<String> guestIds = new List<String>();

    public Table(Integer seats) {
        this.id = 'T' + latestId;
        latestId++;
        this.seats = seats;
    }

    public Boolean isFree(){
         return guestIds.size() < seats;
    }

    public void occupy(Guest g){
        guestIds.add(g.id);
    }
}