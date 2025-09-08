/**
 * Created by norbe on 2025. 09. 08..
 */

public interface IWaiter {
    // ültetés
    Table seatGuests(List<Guest> guests);
    // rendelésfelvétel (visszaad egy Order objektumot)
    Order takeOrder(Table table);
    // szakács meghívja, amikor egy konkrét étel elkészült
    void onMealReady(Table table, Guest guest, Meal meal);
    // amikor egy asztal összes rendelt eleme készen van
    void onAllMealsReady(Order order);
    // futásidejű típus kiiratáshoz
}