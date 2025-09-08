/**
 * Created by norbe on 2025. 09. 08..
 */

public interface IProcurement {
    // inicializáció: beszerzi a konyha alapanyagait
    void initializeInventory();
    // lekérdezhető, mit szereztek be
    List<Ingredient> getInventory();
}