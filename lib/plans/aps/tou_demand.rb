module Plans
  module APS
    class TOUDemand < Base
      def display_name
        "APS/R3 (TOU 4-7 Demand)"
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

      def demand_usage(date, kwh)
        return 0 unless level(date) == 2
        kwh
      end

      def add_demand(date, kwh)
        return 0 unless level(date) == 2
        super
      end

      def demand_rate(date)
        case date.month
        when 5..10 then 19.585
        else            13.747
        end
      end

      def rate(date)
        l = level date
        case date.month
        when 5..10
          l == 2 ? 0.14227 : 0.05943
        else
          case l
          when -1 then 0.03495
          when 2  then 0.09932
          else         0.05938
          end
        end
      end
    end
  end
end
