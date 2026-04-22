module Plans
  module SRP
    class MPower < Base
      include ::SRP::Dates

      def display_name
        "SRP/E24 (M-Power)"
      end

      def fixed_charges
        20
      end

      def level(date)
        :off_peak
      end

      def rate(date)
        case season(date)
        when :winter
          0.1097
        when :summer
          0.1204
        when :summer_peak
          0.1398
        else
          raise "Bad level"
        end
      end
    end
  end
end
