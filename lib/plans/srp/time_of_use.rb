module Plans
  module SRP
    class TimeOfUse < Base
      include ::SRP::Dates

      def display_name
        "SRP/E26 (Time-of-Use)"
      end

      def fixed_charges
        20
      end

      def level(date)
        standard_level date
      end

      def rate(date)
        l = level date
        case season(date)
        when :winter
          case l
          when :off_peak
            0.0891
          when :on_peak
            0.1209
          else
            raise "Bad level"
          end
        when :summer
          case l
          when :off_peak
            0.0903
          when :on_peak
            0.2289
          else
            raise "Bad level"
          end
        when :summer_peak
          case l
          when :off_peak
            0.0926
          when :on_peak
            0.2604
          else
            raise "Bad level"
          end
        else
          raise "Bad level"
        end
      end
    end
  end
end
