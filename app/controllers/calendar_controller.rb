class CalendarController < ApplicationController
  def index
    @technician = Technician.order(:name)
    @work_orders = WorkOrder.includes(:technician, :location)
                            .order(:time)
    @orders_by_tech = @work_orders.group_by(&:technician_id)

  end
end
