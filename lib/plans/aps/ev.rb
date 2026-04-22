module Plans
  module APS
    class ElectricVehicle < Base
      def display_name
        "APS/R-EV (EV Overnight)"
      end

      def notes
        "Requires qualified EV ownership."
      end

      def fixed_charges
        0.458 * 365.25 / 12
      end

      def level(date)
        return 0 if aps_holiday?(date)
        weekday = (1..5).cover?(date.wday)
        return 3 if weekday && (16...19).cover?(date.hour)
        return -1 if weekday && winter?(date) && (10...15).cover?(date.hour)
        return 1 if weekday && (date.hour == 23 || (0...5).cover?(date.hour))
        0
      end

      def rate(date)
        l = level date
        case date.month
        when 5..10
          case l
          when 3  then 0.36824
          when 1  then 0.08468
          else         0.12345
          end
        else
          case l
          when -1 then 0.03495
          when 3  then 0.34820
          when 1  then 0.08468
          else         0.12351
          end
        end
      end
    end
  end
end
