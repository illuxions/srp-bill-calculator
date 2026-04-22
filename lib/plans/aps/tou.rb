module Plans
  module APS
    class TOU < Base
      def display_name
        "APS/TOU-E (TOU 4-7)"
      end

      def fixed_charges
        0.458 * 365.25 / 12
      end

      def level(date)
        return 0 if aps_holiday?(date)
        weekday = (1..5).cover?(date.wday)
        return 2 if weekday && (16...19).cover?(date.hour)
        return -1 if weekday && winter?(date) && (10...15).cover?(date.hour)
        0
      end

      def rate(date)
        l = level date
        case date.month
        when 5..10
          l == 2 ? 0.34396 : 0.12345
        else
          case l
          when -1 then 0.03495
          when 2  then 0.32543
          else         0.12351
          end
        end
      end
    end
  end
end
