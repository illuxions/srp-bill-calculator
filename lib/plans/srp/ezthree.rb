module Plans
  module SRP
    class EZThree < Base
      include ::SRP::Dates

      def display_name
        start = @options.fetch(:srp_ez3_start_hour, "15").to_i
        window = start == 16 ? "4-7" : "3-6"
        "SRP/E21 (EZ-3 #{window})"
      end

      def fixed_charges
        20
      end

      def level(date)
        return :off_peak if holiday?(date)
        case date.wday
        when 0, 6
          :off_peak
        else
          start = @options.fetch(:srp_ez3_start_hour, "15").to_i
          (start...start + 3).cover?(date.hour) ? :on_peak : :off_peak
        end
      end

      def rate(date)
        l = level date
        start = @options.fetch(:srp_ez3_start_hour, "15").to_i
        if start == 16
          rate_4_7(l, date)
        else
          rate_3_6(l, date)
        end
      end

      private

      def rate_3_6(l, date)
        case season(date)
        when :winter
          case l
          when :off_peak then 0.0970
          when :on_peak  then 0.1294
          else raise "Bad level"
          end
        when :summer
          case l
          when :off_peak then 0.1030
          when :on_peak  then 0.3096
          else raise "Bad level"
          end
        when :summer_peak
          case l
          when :off_peak then 0.1069
          when :on_peak  then 0.3661
          else raise "Bad level"
          end
        else
          raise "Bad level"
        end
      end

      def rate_4_7(l, date)
        case season(date)
        when :winter
          case l
          when :off_peak then 0.0964
          when :on_peak  then 0.1287
          else raise "Bad level"
          end
        when :summer
          case l
          when :off_peak then 0.1022
          when :on_peak  then 0.3087
          else raise "Bad level"
          end
        when :summer_peak
          case l
          when :off_peak then 0.1060
          when :on_peak  then 0.3652
          else raise "Bad level"
          end
        else
          raise "Bad level"
        end
      end
    end
  end
end
