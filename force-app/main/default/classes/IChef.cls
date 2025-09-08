/**
 * Created by norbe on 2025. 09. 08..
 */

public interface IChef {
    // kap egy rendelést (tartalmazza az összes vendég-meal párost)
    void handleOrder(Order order, IWaiter callerWaiter);
    // visszaadható, mely konyhai specialitásokkal dolgozik (szűréshez, ha akarjuk)
    String cuisineType();
}