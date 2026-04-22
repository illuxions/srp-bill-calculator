module Plans
  module SRP
    class Conserve < Base
      include ::SRP::Dates

      def display_name
        "SRP/E28 (Conserve 6-9)"
      end

      def fixed_charges
        20
      end

      def level(date)
        on_peak = !holiday?(date) && date.wday != 0 && date.wday != 6 && (18...21).cover?(date.hour)
        return :on_peak if on_peak
        return :super_off_peak if (8...15).cover?(date.hour)
        :off_peak
      end

      def rate(date)
        l = level date
        case season(date)
        when :winter
          case l
          when :super_off_peak then 0.0432
          when :off_peak       then 0.1355
          when :on_peak        then 0.1508
          else raise "Bad level"
          end
        when :summer
          case l
          when :super_off_peak then 0.0395
          when :off_peak       then 0.1506
          when :on_peak        then 0.1885
          else raise "Bad level"
          end
        when :summer_peak
          case l
          when :super_off_peak then 0.0661
          when :off_peak       then 0.1276
          when :on_peak        then 0.4020
          else raise "Bad level"
          end
        else
          raise "Bad level"
        end
      end
    end
  end
end
