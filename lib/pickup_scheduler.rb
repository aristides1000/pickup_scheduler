# frozen_string_literal: true

require 'bigdecimal'

# Validates pickup windows, cutoff hours, and vehicle load ratios.
module PickupScheduler
  DEFAULT_HOURS = (9..18).freeze

  def self.within_window?(hour:, window: DEFAULT_HOURS)
    hour_int = hour.to_i
    window.cover?(hour_int)
  end

  def self.load_ratio(assigned_packages:, max_packages:)
    max_int = max_packages.to_i
    raise ArgumentError, 'max_packages must be positive' if max_int <= 0

    ratio_float = assigned_packages.to_f / max_int.to_f
    BigDecimal(ratio_float.to_s).round(4)
  end

  def self.valid_hours(hours:, window: DEFAULT_HOURS)
    hours.select { |h| within_window?(hour: h, window: window) }
  end
end
