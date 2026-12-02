# Automations live here instead of the UI, so the editor shows them
# read-only. The ids are the ones the UI gave them, which keeps their
# automation.* entities and history.
_: {
  flake.modules.nixos.home-assistant =
    let
      lightOn = target: data: {
        action = "light.turn_on";
        inherit target data;
      };
      lightOff = target: {
        action = "light.turn_off";
        inherit target;
      };
      areas = area_id: { inherit area_id; };
      entity = entity_id: { inherit entity_id; };
      basement.floor_id = "basement";
      brightness = brightness_pct: { inherit brightness_pct; };
      weekdays = [
        "mon"
        "tue"
        "wed"
        "thu"
        "fri"
      ];
    in
    {
      services.home-assistant.config.automation = [
        {
          id = "1761652889951";
          alias = "Workday Morning";
          triggers = [
            {
              trigger = "time";
              at = "05:00:00";
              weekday = weekdays;
            }
          ];
          actions = [
            (lightOn (areas "sitting_room") (brightness 100))
            (lightOn (areas "study") {
              color_temp_kelvin = 4200;
              brightness_pct = 42;
            })
          ];
        }
        {
          id = "1761652770628";
          alias = "Sunrise+30";
          triggers = [
            {
              trigger = "sun";
              event = "sunrise";
              offset = "00:30:00";
            }
          ];
          actions = [
            (lightOff (
              areas [
                "living_room"
                "study"
                "staircase"
              ]
              // basement
            ))
          ];
        }
        {
          id = "1761653029332";
          alias = "Sunset-30";
          triggers = [
            {
              trigger = "sun";
              event = "sunset";
              offset = "-00:30:00";
            }
          ];
          actions = [
            (lightOn (areas "living_room") (brightness 100))
            (lightOn (areas "staircase") (brightness 42))
            (lightOn basement (brightness 50))
          ];
        }
        {
          id = "1766017202455";
          alias = "19:00";
          triggers = [
            {
              trigger = "time";
              at = "19:00:00";
            }
          ];
          actions = [
            (lightOn (entity "light.chases_room") { })
            (lightOn (entity "light.master") { })
          ];
        }
        {
          id = "1761653150748";
          alias = "Nighttime";
          triggers = [
            {
              trigger = "time";
              at = "22:00:00";
            }
          ];
          actions = [
            (lightOff (areas [
              "study"
              "sitting_room"
            ]))
            (lightOn (areas "living_room") (brightness 50))
          ];
        }
        {
          id = "1762176442242";
          alias = "Thanksgiving lights";
          # input_datetime.november is a helper made in the UI.
          triggers = [
            {
              trigger = "time";
              at = "input_datetime.november";
            }
          ];
          actions = [
            (lightOn (entity "light.par38_tune_color") {
              rgb_color = [
                224
                27
                36
              ];
            })
            (lightOn (entity "light.par38_tune_color_2") {
              rgb_color = [
                255
                120
                0
              ];
            })
            (lightOn (entity "light.par38_tune_color_3") {
              rgb_color = [
                246
                211
                45
              ];
            })
          ];
        }
      ];
    };
}
