require_relative "./base"

module Plans
  module APS
    class Base < ::Plans::SolarBase
      def reset_monthly_usage
        [0, @monthly_usage].min
      end

      def winter?(date)
        (1..4).cover?(date.month) || (11..12).cover?(date.month)
      end

      def aps_holiday?(date)
        m, d, wday = date.month, date.day, date.wday
        (m == 1 && d == 1) ||                                       # New Year's Day
        (m == 1 && wday == 1 && (15..21).cover?(d)) ||              # MLK Day (3rd Mon Jan)
        (m == 2 && wday == 1 && (15..21).cover?(d)) ||              # Presidents Day (3rd Mon Feb)
        (m == 3 && d == 31) ||                                       # Cesar Chavez Day
        (m == 5 && wday == 1 && (25..31).cover?(d)) ||              # Memorial Day (last Mon May)
        (m == 6 && d == 19) ||                                       # Juneteenth
        (m == 7 && d == 4) ||                                        # Independence Day
        (m == 9 && wday == 1 && (1..7).cover?(d)) ||                # Labor Day (1st Mon Sep)
        (m == 10 && wday == 1 && (8..14).cover?(d)) ||              # Indigenous Peoples' Day (2nd Mon Oct)
        (m == 11 && d == 11) ||                                      # Veterans Day
        (m == 11 && wday == 4 && (22..28).cover?(d)) ||             # Thanksgiving (4th Thu Nov)
        (m == 12 && d == 24) ||                                      # Christmas Eve
        (m == 12 && d == 25) ||                                      # Christmas Day
        (m == 12 && d == 31)                                         # New Year's Eve
      end

      def holiday?(date)
        aps_holiday?(date)
      end
    end

    require_relative "aps/fixed_energy"
    require_relative "aps/tou"
    require_relative "aps/tou_demand"
    require_relative "aps/ev"
    require_relative "aps/saver_choice"
    require_relative "aps/saver_choice_plus"
    require_relative "aps/saver_choice_max"
    require_relative "aps/saver_choice_tech"
    require_relative "aps/premier_choice"
    require_relative "aps/premier_choice_large"
    require_relative "aps/lite_choice"

    PLANS = [
      Plans::APS::FixedEnergy,
      Plans::APS::TOU,
      Plans::APS::TOUDemand,
      Plans::APS::ElectricVehicle,
      Plans::APS::SaverChoice,
      Plans::APS::SaverChoiceMax,
      Plans::APS::SaverChoicePlus,
      Plans::APS::SaverChoiceTech,
      Plans::APS::PremierChoice,
      Plans::APS::PremierChoiceLarge,
      Plans::APS::LiteChoice,
    ]
  end
end
