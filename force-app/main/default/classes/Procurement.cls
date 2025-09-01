/**
 * Created by norbe on 2025. 09. 01..
 */

public with sharing class Procurement {
    public static List<Ingredient> procureIngredients() {
        return new List<Ingredient>{
                new Ingredient('beans'),
                new Ingredient('corn'),
                new Ingredient('chili'),
                new Ingredient('beef')
        };
    }
}