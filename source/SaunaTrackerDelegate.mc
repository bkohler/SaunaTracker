import Toybox.Lang;
import Toybox.WatchUi;

class SaunaTrackerDelegate extends WatchUi.BehaviorDelegate {

    function initialize() {
        BehaviorDelegate.initialize();
    }

    function onMenu() as Boolean {
        // Build the main menu
        var menu = new WatchUi.Menu();
        menu.setTitle("Sauna Tracker");
        menu.addItem(WatchUi.loadResource(Rez.Strings.StartSession), :start_session);
        menu.addItem(WatchUi.loadResource(Rez.Strings.Configure), :configure);
        menu.addItem(WatchUi.loadResource(Rez.Strings.History), :history);
        
        WatchUi.pushView(menu, new SaunaMainMenuDelegate(), WatchUi.SLIDE_UP);
        return true;
    }
    
    function onSelect() as Boolean {
        // For now, trigger menu on select key too
        return onMenu();
    }

}
