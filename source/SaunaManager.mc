import Toybox.Application.Storage;
import Toybox.Lang;
import Toybox.System;

class SaunaManager {

    private static const STORAGE_KEY_SAUNAS = "saunas_v1";

    // Data Structure:
    // Array of Dictionaries:
    // [
    //   { "id": 12345, "name": "Gym", "temp": 80 },
    //   { "id": 67890, "name": "Home", "temp": 90 }
    // ]

    static function getSaunas() as Array<Dictionary> {
        var saunas = Storage.getValue(STORAGE_KEY_SAUNAS);
        if (saunas == null) {
            return [] as Array<Dictionary>;
        }
        return saunas as Array<Dictionary>;
    }

    static function saveSaunas(saunas as Array<Dictionary>) as Void {
        Storage.setValue(STORAGE_KEY_SAUNAS, saunas);
    }

    static function addSauna(name as String, temp as Number) as Void {
        var saunas = getSaunas();
        
        // Simple ID generation using system time or random
        var id = System.getTimer(); 
        
        var newSauna = {
            "id" => id,
            "name" => name,
            "temp" => temp
        };
        
        saunas.add(newSauna);
        saveSaunas(saunas);
        System.println("Added Sauna: " + name);
    }

    static function updateSauna(id as Number, name as String, temp as Number) as Void {
        var saunas = getSaunas();
        for (var i = 0; i < saunas.size(); i++) {
            var s = saunas[i];
            if (s["id"] == id) {
                s["name"] = name;
                s["temp"] = temp;
                saunas[i] = s;
                saveSaunas(saunas);
                return;
            }
        }
    }

    static function deleteSauna(id as Number) as Void {
        var saunas = getSaunas();
        var newSaunas = [] as Array<Dictionary>;
        
        for (var i = 0; i < saunas.size(); i++) {
            if (saunas[i]["id"] != id) {
                newSaunas.add(saunas[i]);
            }
        }
        
        saveSaunas(newSaunas);
        System.println("Deleted Sauna ID: " + id);
    }

    static function getSauna(id as Number) as Dictionary? {
        var saunas = getSaunas();
        for (var i = 0; i < saunas.size(); i++) {
            if (saunas[i]["id"] == id) {
                return saunas[i];
            }
        }
        return null;
    }
}
