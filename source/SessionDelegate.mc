import Toybox.WatchUi;
import Toybox.Timer;
import Toybox.System;
import Toybox.Lang;

class SessionDelegate extends WatchUi.BehaviorDelegate {

    private var _recorder as SessionRecorder;
    private var _view as SessionView;
    private var _refreshTimer as Timer.Timer;
    
    private var _round as Number = 1;
    private var _isResting as Boolean = false;

    function initialize(view as SessionView, recorder as SessionRecorder) {
        BehaviorDelegate.initialize();
        _view = view;
        _recorder = recorder; // Already started by caller or we start here? Caller started it.
        
        // Ensure View has initial state
        _view.updateState(_round, _isResting);

        _refreshTimer = new Timer.Timer();
        _refreshTimer.start(method(:onTimer), 1000, true);
    }

    function onTimer() as Void {
        WatchUi.requestUpdate();
    }

    function onSelect() as Boolean {
        // When select is pressed, we show context menu based on state
        var menu = new WatchUi.Menu();
        menu.setTitle(_isResting ? "Resting..." : "Round " + _round);
        
        if (_isResting) {
            menu.addItem("Start Next Round", :next_round);
        } else {
            menu.addItem("Finish Round", :finish_round);
        }
        
        menu.addItem("Resume", :resume); // Just close menu
        menu.addItem("End Session", :save_menu); // Go to save/discard
        
        WatchUi.pushView(menu, new SessionControlMenuDelegate(self), WatchUi.SLIDE_UP);
        return true;
    }
    
    // API for the Menu Delegate
    function finishRound() as Void {
        _recorder.markLap(); // Mark end of active round
        _isResting = true;
        _view.updateState(_round, _isResting);
    }
    
    function startNextRound() as Void {
        _recorder.markLap(); // Mark end of rest lap
        _round++;
        _isResting = false;
        _recorder.setRound(_round);
        _view.updateState(_round, _isResting);
    }
    
    function stopAndSave() as Void {
        _recorder.stop();
        _recorder.save();
        exit();
    }
    
    function stopAndDiscard() as Void {
        _recorder.stop();
        _recorder.discard();
        exit();
    }
    
    private function exit() as Void {
        _refreshTimer.stop();
        WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
    }
}

class SessionControlMenuDelegate extends WatchUi.MenuInputDelegate {
    private var _delegate as SessionDelegate;

    function initialize(delegate as SessionDelegate) {
        MenuInputDelegate.initialize();
        _delegate = delegate;
    }

    function onMenuItem(item as Symbol) as Void {
        if (item == :resume) {
            // Do nothing
        } else if (item == :finish_round) {
            _delegate.finishRound();
        } else if (item == :next_round) {
            _delegate.startNextRound();
        } else if (item == :save_menu) {
            // Push sub-menu for Save/Discard
            var menu = new WatchUi.Menu();
            menu.setTitle("End Session?");
            menu.addItem("Save", :save);
            menu.addItem("Discard", :discard);
            WatchUi.pushView(menu, new SessionEndMenuDelegate(_delegate), WatchUi.SLIDE_LEFT);
            return; // Don't pop yet
        }
    }
}

class SessionEndMenuDelegate extends WatchUi.MenuInputDelegate {
    private var _delegate as SessionDelegate;
    function initialize(delegate as SessionDelegate) {
        MenuInputDelegate.initialize();
        _delegate = delegate;
    }
    function onMenuItem(item as Symbol) as Void {
        if (item == :save) {
            _delegate.stopAndSave();
            WatchUi.popView(WatchUi.SLIDE_IMMEDIATE); // Close End Menu
            WatchUi.popView(WatchUi.SLIDE_IMMEDIATE); // Close Control Menu
            WatchUi.popView(WatchUi.SLIDE_RIGHT); // Close Session View
        } else if (item == :discard) {
             _delegate.stopAndDiscard();
             WatchUi.popView(WatchUi.SLIDE_IMMEDIATE); 
             WatchUi.popView(WatchUi.SLIDE_IMMEDIATE); 
             WatchUi.popView(WatchUi.SLIDE_RIGHT); 
        }
    }
}