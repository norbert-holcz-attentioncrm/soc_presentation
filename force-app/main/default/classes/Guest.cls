/**
 * Created by norbe on 2025. 09. 01..
 */

public class Guest {
    private static Integer latestId = 0;
    public String id;
    public String tableId;
    public String orderId;

    public Guest() {
        this.id = 'G' + latestId;
        latestId++;
    }
}