module Plans
  module APS
    class FixedEnergy < Base
      def display_name
        "APS/R1 (Fixed Energy)"
      end

      def notes
        avg = @usage_by_month.values.inject(:+) / @usage_by_month.length
        tier = avg <= 600 ? "Tier 1" : avg < 1000 ? "Tier 2" : "Tier 3"
        "#{tier} based on #{format "%2.0f", avg} kWh/mo avg."
      end

      def fixed_charges
        avg = (@usage_by_month || {}).values
        if avg.any? && (avg.inject(:+) / avg.length) <= 600
          0.362 * 365.25 / 12
        else
          0.458 * 365.25 / 12
        end
      end

      def rate(date)
        avg = (@usage_by_month || {}).values
        monthly_avg = avg.any? ? avg.inject(:+) / avg.length : 1000
        if monthly_avg <= 600
          0.12925
        elsif monthly_avg < 1000
          0.14052
        else
          0.15418
        end
      end
    end
  end
end
