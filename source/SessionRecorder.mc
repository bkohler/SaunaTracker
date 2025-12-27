import Toybox.ActivityRecording;
import Toybox.FitContributor;
import Toybox.System;
import Toybox.Lang;

class SessionRecorder {

    private var _session as Session?;
    private var _saunaNameField as Field?;
    private var _saunaTempField as Field?;
    private var _roundsField as Field?;
    
    // Field IDs - must be unique within the app
    private const FIELD_ID_SAUNA_NAME = 0;
    private const FIELD_ID_SAUNA_TEMP = 1;
    private const FIELD_ID_ROUNDS = 2;

    function initialize() {
    }

    function startSession(saunaName as String, saunaTemp as Number) as Void {
        if ((Toybox has :ActivityRecording) == false) {
            System.println("Device does not support ActivityRecording");
            return;
        }

        if (_session == null) {
            _session = ActivityRecording.createSession({
                :name => "Sauna",
                :sport => ActivityRecording.SPORT_GENERIC,
                :subSport => ActivityRecording.SUB_SPORT_GENERIC
            });

            setupFitFields(saunaName, saunaTemp);
        }

        if (_session != null) {
            _session.start();
        }
    }

    private function setupFitFields(name as String, temp as Number) as Void {
        // Create custom FIT fields
        // Field 0: Sauna Name (String)
        _saunaNameField = _session.createField(
            "sauna_name",
            FIELD_ID_SAUNA_NAME,
            FitContributor.DATA_TYPE_STRING,
            {:mesgType => FitContributor.MESG_TYPE_SESSION, :count => 16} // 16 bytes max
        );
        if (_saunaNameField != null) {
            _saunaNameField.setData(name);
        }

        // Field 1: Temperature (Float/Number)
        _saunaTempField = _session.createField(
            "sauna_temp",
            FIELD_ID_SAUNA_TEMP,
            FitContributor.DATA_TYPE_FLOAT,
            {:mesgType => FitContributor.MESG_TYPE_SESSION, :units => "C"}
        );
        if (_saunaTempField != null) {
            _saunaTempField.setData(temp.toFloat());
        }
        
        // Field 2: Rounds (Uint8) - Initialize to 1
        _roundsField = _session.createField(
            "rounds",
            FIELD_ID_ROUNDS,
            FitContributor.DATA_TYPE_UINT8,
            {:mesgType => FitContributor.MESG_TYPE_SESSION}
        );
        if (_roundsField != null) {
            _roundsField.setData(1);
        }
    }

    function stop() as Void {
        if (_session != null && _session.isRecording()) {
            _session.stop();
        }
    }

    function save() as Void {
        if (_session != null) {
            _session.save();
            _session = null;
        }
    }

    function discard() as Void {
        if (_session != null) {
            _session.discard();
            _session = null;
        }
    }

    function markLap() as Void {
        if (_session != null && _session.isRecording()) {
            _session.addLap();
        }
    }
    
    function setRound(r as Number) as Void {
        if (_roundsField != null) {
            _roundsField.setData(r);
        }
    }

    function isRecording() as Boolean {
        if (_session != null) {
            return _session.isRecording();
        }
        return false;
    }
}
