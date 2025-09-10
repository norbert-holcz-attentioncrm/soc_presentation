/**
 * Created by norbe on 2025. 09. 10..
 */

public class OrderItem {
    public Guest guest;
    public String cuisineType;
    public String desiredMeal;
    public OrderItem(Guest g){
        this.guest = g;
        this.cuisineType = g.cuisineType;
        this.desiredMeal = g.desiredMeal;
    }
}