/**
 * Created by norbe on 2025. 09. 08..
 */

public class NormalWaiter extends AbstractWaiter {
    public override String getName(){ return 'NormalWaiter'; }
    // a NormalWaiter a super implementációkat használja (tehát csak super hívások szükséges)
    // ha külön viselkedést szeretnél, itt overridelj
}
