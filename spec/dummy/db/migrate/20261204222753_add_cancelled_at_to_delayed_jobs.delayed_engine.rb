# frozen_string_literal: true

# This migration comes from delayed_engine (originally 20261012154653)
class AddCancelledAtToDelayedJobs < ActiveRecord::Migration[7.1]
  def change
    add_column :delayed_jobs, :cancelled_at, :datetime
    add_column :failed_jobs, :cancelled_at, :datetime
  end
end
