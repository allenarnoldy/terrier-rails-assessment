require 'csv'
namespace :import do
    task :all => [:create_locations, :create_technicians, :create_work_orders]
    desc "import from csv"
    task :create_locations => :environment do
        filename = "db/locations.csv"
        CSV.foreach(filename, headers: true) do |row|
            Location.find_or_create_by(
                id: row["id"],
                name: row["name"],
                city: row["city"]
            )
        end
    end
    task :create_technicians => :environment do
        filename = "db/technicians.csv"
        CSV.foreach(filename, headers: true) do |row|
            Technician.find_or_create_by(
                id: row["id"],
                name: row["name"]
            ) 
        end
    end
    task :create_work_orders => :environment do 
        filename = "db/work_orders.csv"
        CSV.foreach(filename, headers:true) do |row|
            WorkOrder.find_or_create_by(
                id: row["id"],
                technician_id: row["technician_id"],
                location_id: row["location_id"],
                time: row["time"],
                duration: row["duration"],
                price: row["price"]
            )
        end
    end
end