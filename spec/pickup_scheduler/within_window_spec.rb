# frozen_string_literal: true

require 'spec_helper'

RSpec.describe PickupScheduler, '.within_window?' do
  it 'returns true when integer hour lies inside the pickup Range' do
    expect(described_class.within_window?(hour: '14')).to be(true)
  end

  it 'returns false when hour is outside the pickup Range' do
    expect(described_class.within_window?(hour: 21)).to be(false)
  end
end
