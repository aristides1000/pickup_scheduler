# frozen_string_literal: true

require 'spec_helper'

RSpec.describe PickupScheduler, '.load_ratio' do
  include_context 'with pickup candidate hours'

  it 'filters hours using Enumerable select' do
    expect(described_class.valid_hours(hours: candidate_hours)).to eq([9, 14, 18])
  end

  it 'computes decimal load ratio from assigned and max packages' do
    expect(described_class.load_ratio(assigned_packages: 3, max_packages: 4)).to eq(BigDecimal('0.75'))
  end
end
