import Toybox.WatchUi;
import Toybox.Lang;

class SaunaEditDelegate extends WatchUi.MenuInputDelegate {
    
    var saunaId as Number;

    function initialize(id as Number) {
        MenuInputDelegate.initialize();
        saunaId = id;
    }

    function onMenuItem(item as Symbol) as Void {
        if (item == :delete) {
            SaunaManager.deleteSauna(saunaId);
            WatchUi.popView(WatchUi.SLIDE_IMMEDIATE); // Close Edit Menu
            WatchUi.popView(WatchUi.SLIDE_IMMEDIATE); // Close Config Menu (to refresh)
        }
    }
}
