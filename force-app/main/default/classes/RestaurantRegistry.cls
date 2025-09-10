/**
 * Created by norbe on 2025. 09. 09..
 */
public with sharing class RestaurantRegistry {
    private static final Map<String, IProcurement> PROCUREMENT_REGISTRY = new Map<String, IProcurement>{
            'Online' => new OnlineProcurement(),
            'Offline' => new OfflineProcurement()
    };

    private static final Map<String, IWaiter> WAITER_REGISTRY = new Map<String, IWaiter>{
            'Normal' => new NormalWaiter(),
            'Vip' => new VIPWaiter()
    };

    private static final Map<String, IChef> CHEF_REGISTRY = new Map<String, IChef>{
            'Italian' => new ItalianChef(),
            'Chinese' => new ChineseChef()
    };

    public static IProcurement getProcurement(String procurementKey){
        return PROCUREMENT_REGISTRY.get(procurementKey);
    }

    public static IWaiter getWaiter(String waiterKey){
        return WAITER_REGISTRY.get(waiterKey);
    }

    public static List<IChef> getChefs(List<String> chefKeys){
        List<IChef> chefs = new List<IChef>();
        for (String chefKey : chefKeys) {
            IChef c = CHEF_REGISTRY.get(chefKey);
            if (c != null) chefs.add(c);
        }
        return chefs;
    }
}