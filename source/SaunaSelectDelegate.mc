import Toybox.WatchUi;
import Toybox.Lang;

class SaunaSelectDelegate extends WatchUi.MenuInputDelegate {

    function initialize() {
        MenuInputDelegate.initialize();
    }

    function onMenuItem(item as Symbol) as Void {
        if (item instanceof Number) {
            var id = item as Number;
            var sauna = SaunaManager.getSauna(id);
            if (sauna != null) {
                var name = sauna["name"] as String;
                var temp = sauna["temp"] as Number;
                
                var recorder = new SessionRecorder();
                recorder.startSession(name, temp);
                
                var view = new SessionView(name, temp);
                var delegate = new SessionDelegate(view, recorder);
                WatchUi.pushView(view, delegate, WatchUi.SLIDE_LEFT);
            }
        }
    }
}
