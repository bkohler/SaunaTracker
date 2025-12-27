import Toybox.WatchUi;
import Toybox.Graphics;
import Toybox.Activity;
import Toybox.Lang;

class SessionView extends WatchUi.View {

    private var _saunaName as String;
    private var _saunaTemp as Number;
    private var _round as Number = 1;
    private var _isResting as Boolean = false;

    function initialize(saunaName as String, saunaTemp as Number) {
        View.initialize();
        _saunaName = saunaName;
        _saunaTemp = saunaTemp;
    }
    
    function updateState(round as Number, isResting as Boolean) as Void {
        _round = round;
        _isResting = isResting;
        WatchUi.requestUpdate();
    }

    function onLayout(dc as Dc) as Void {
        // Simple programmatic layout for now
    }

    function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();
        
        var width = dc.getWidth();
        var height = dc.getHeight();
        var centerX = width / 2;
        var centerY = height / 2;

        // Draw Header (Sauna Name or REST)
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        var header = _isResting ? "REST" : _saunaName;
        dc.drawText(centerX, centerY - 60, Graphics.FONT_MEDIUM, header, Graphics.TEXT_JUSTIFY_CENTER);

        // Draw Subheader (Round info or Temp)
        dc.setColor(Graphics.COLOR_ORANGE, Graphics.COLOR_TRANSPARENT);
        var sub = _isResting ? "Recover" : ("Round " + _round + " (" + _saunaTemp + "C)");
        dc.drawText(centerX, centerY - 30, Graphics.FONT_SMALL, sub, Graphics.TEXT_JUSTIFY_CENTER);

        // Draw Timer
        var info = Activity.getActivityInfo();
        var timeStr = "00:00";
        var hrStr = "-- bpm";

        if (info != null) {
            if (info.timerTime != null) {
                var seconds = info.timerTime / 1000;
                var m = seconds / 60;
                var s = seconds % 60;
                timeStr = Lang.format("$1$:$2$", [m.format("%02d"), s.format("%02d")]);
            }
            if (info.currentHeartRate != null) {
                hrStr = info.currentHeartRate + " bpm";
            }
        }

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, centerY + 10, Graphics.FONT_NUMBER_HOT, timeStr, Graphics.TEXT_JUSTIFY_CENTER);

        // Draw Heart Rate
        dc.setColor(Graphics.COLOR_RED, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, centerY + 60, Graphics.FONT_MEDIUM, hrStr, Graphics.TEXT_JUSTIFY_CENTER);
    }
}
