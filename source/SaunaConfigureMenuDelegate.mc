import Toybox.WatchUi;
import Toybox.System;
import Toybox.Lang;

class SaunaConfigureMenuDelegate extends WatchUi.MenuInputDelegate {

    function initialize() {
        MenuInputDelegate.initialize();
    }

    function onMenuItem(item as Symbol) as Void {
        if (item == :add_new) {
            // For MVP, just add a default one. 
            // Real implementation requires TextPicker and NumberPicker
            // Using a unique name based on timer to verify it works
            SaunaManager.addSauna("Sauna " + (System.getTimer() % 1000), 80);
            
            // Pop back to refresh (rudimentary way to refresh list)
            WatchUi.popView(WatchUi.SLIDE_RIGHT); 
        } else if (item instanceof Number) {
            // It's a sauna ID
            var id = item as Number;
            // Show Action Menu for this sauna
            var menu = new WatchUi.Menu();
            menu.setTitle("Edit Sauna");
            menu.addItem("Delete", :delete);
            // Pass the ID to the next delegate
            WatchUi.pushView(menu, new SaunaEditDelegate(id), WatchUi.SLIDE_LEFT);
        }
    }
}
