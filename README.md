# README

## Requirements

- Ruby 3.4.9
- Rails 8.1.3

## Setup

1. Clone the repository and navigate to the directory:
   ```
   git clone https://github.com/allenarnoldy/terrier-rails-assessment.git
   ```
   ```
   cd terrier-rails-assessment
   ```

2. Run the following commands:
   ```
   bundle install
   ```
   ```
   rails db:create db:migrate
   ```
   ```
   rake import:all
   ```

3. Start the server:
   ```
   rails server
   ```
   
## Approach

Having not built a Rails application before, I started by working through the [Rails Guides](https://guides.rubyonrails.org/getting_started.html) to get familiar with the framework's conventions around routing, models, and controllers.

I focused on the data layer first — setting up the three database tables (technicians, locations, work_orders) and writing the rake import tasks to load the CSVs. I verified the data looked correct in the Rails console before touching the UI.

From there I moved to the scheduling grid. The main challenge was that standard table or grid layouts don't work (hint). I used absolute positioning, converting each work order's start time to a pixel offset from the top of the column. I also wrote a `CalendarHelper` to handle overlapping work orders in the same technician column, splitting their widths proportionally so both remain visible.

The click-to-gap feature was implemented in client-side JavaScript. On click, it reads the surrounding order-block positions from data attributes and calculates the available window between the previous work order's end and the next one's start.

## Future Improvements

- Add an alert modal 
- Ability to create, edit, delete work orders directly from the grid
- User authentication
- Code Cleanup
   