import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class SaunaMainMenuDelegate extends WatchUi.MenuInputDelegate {

    function initialize() {
        MenuInputDelegate.initialize();
    }

    function onMenuItem(item as Symbol) as Void {
        if (item == :start_session) {
            var saunas = SaunaManager.getSaunas();
            var menu = new WatchUi.Menu();
            menu.setTitle("Select Sauna");
            
            if (saunas.size() == 0) {
                menu.addItem("No Saunas Set", :none);
            } else {
                for(var i=0; i < saunas.size(); i++) {
                    var s = saunas[i];
                    menu.addItem(s["name"], s["id"]);
                }
            }
            
            WatchUi.pushView(menu, new SaunaSelectDelegate(), WatchUi.SLIDE_LEFT);
        } else if (item == :configure) {
            var menu = new WatchUi.Menu();
            menu.setTitle("Manage Saunas");
            
            var saunas = SaunaManager.getSaunas();
            for(var i=0; i < saunas.size(); i++) {
                var s = saunas[i];
                menu.addItem(s["name"], s["id"]);
            }
            
            menu.addItem("[Add New]", :add_new);
            
            WatchUi.pushView(menu, new SaunaConfigureMenuDelegate(), WatchUi.SLIDE_LEFT);
        } else if (item == :history) {
            System.println("History Selected");
        }
    }

}
