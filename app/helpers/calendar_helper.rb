module CalendarHelper
  def calculate_order_layout(current_order, all_orders)
    hour = current_order.time.hour
    minute = current_order.time.min
    start_min = (hour - 4) * 60 + minute
    end_min = start_min + current_order.duration

    overlapping_orders = []
    all_orders.each do |o|
      o_start = o.time
      o_end = o.time + o.duration.minutes
      current_start = current_order.time
      current_end = current_order.time + current_order.duration.minutes

      if current_start < o_end && current_end > o_start
        overlapping_orders.push(o)
      end
    end

    count = overlapping_orders.length
    if count == 0
      count = 1
    end

    width = 95.0 / count

    index = 0
    i = 0
    overlapping_orders.each do |o|
      if o == current_order
        index = i
      end
      i = i + 1
    end

    left = (index * width) + 2

    result = {}
    result[:start_min] = start_min
    result[:end_min] = end_min
    result[:width] = width.round(2)
    result[:left] = left.round(2)

    result
  end
end
