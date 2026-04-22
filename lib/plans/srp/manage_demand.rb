module Plans
  module SRP
    class ManageDemand < Base
      include AverageDemandConcern
      include ::SRP::Dates

      def display_name
        "SRP/E16 (Manage Demand 5-10)"
      end

      def notes
        "Demand charges are estimated and may be inaccurate." unless @demand_schedule
      end

      def fixed_charges
        20
      end

      def level(date)
        on_peak = !holiday?(date) && date.wday != 0 && date.wday != 6 && (17...22).cover?(date.hour)
        return :on_peak if on_peak
        return :super_off_peak if (8...15).cover?(date.hour)
        :off_peak
      end

      def demand_usage(date, kwh)
        return 0 if level(date) != :on_peak
        if @demand_schedule
          demand_for_period(date)
        else
          kwh * 1.15
        end
      end

      def add_demand(date, kwh)
        return 0 unless level(date) == :on_peak
        super
      end

      def demand_rate(date)
        case season(date)
        when :winter      then 9.61
        when :summer      then 13.56
        when :summer_peak then 17.78
        else 9.61
        end
      end

      def rate(date)
        l = level date
        case season(date)
        when :winter
          case l
          when :super_off_peak then 0.0438
          when :off_peak       then 0.0994
          when :on_peak        then 0.1119
          else raise "Bad level"
          end
        when :summer
          case l
          when :super_off_peak then 0.0393
          when :off_peak       then 0.0995
          when :on_peak        then 0.1257
          else raise "Bad level"
          end
        when :summer_peak
          case l
          when :super_off_peak then 0.0622
          when :off_peak       then 0.0996
          when :on_peak        then 0.1654
          else raise "Bad level"
          end
        else
          raise "Bad level"
        end
      end
    end
  end
end
