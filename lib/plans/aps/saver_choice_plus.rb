module Plans
  module APS
    class SaverChoicePlus < Base
      include AverageDemandConcern

      def self.solar_eligible
        true
      end

      def display_name
        "APS/R2 (Saver Choice Plus)"
      end

      def notes
        "Frozen plan."
      end

      def fixed_charges
        0.468 * 365.25 / 12
      end

      def demand_usage(date, kwh)
        return 0 unless level(date) == 1
        kwh
      end

      def demand_rate(date)
        9.389
      end

      def level(date)
        return 0 if aps_holiday?(date)
        case date.wday
        when 0, 6
          0
        else
          (15...20).cover?(date.hour) ? 1 : 0
        end
      end

      def rate(date)
        l = level date
        case date.month
        when 5..10
          l == 1 ? 0.14585 : 0.08619
        else
          l == 1 ? 0.12189 : 0.08612
        end
      end
    end
  end
end
