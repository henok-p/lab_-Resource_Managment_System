class App
  require_relative"resource"
  require_relative"booking"
  require_relative"user"

  user1= User.new(id: 1,name: "what",role: 'rolle1')
  user2=User.new( id:2,name: "what",role: "rolle2")


resource1 = Resource.new(id: 1, name: "Microscope", category: "lab")
resource2 = Resource.new(id: 2, name: "Laptop", category: "electronics")

puts " == Booking for users one and two =="

booking1 = Booking.new(user: user1, resource: resource1)
booking2 = Booking.new(user: user2, resource: resource2)

puts "\nBooking status: #{booking1.status}"
puts "Is resource available? #{resource1.available?}"

puts "\nTrying to create a conflicting booking..."
begin
  booking2 = Booking.new(user: user2, resource: resource1)
rescue ResourceUnavailableError => e

  puts "Conflict blocked: #{e.message}"
end

puts "\nCancelling the first booking..."
booking1.cancel
puts "Booking status after cancellation: #{booking1.status}"
puts "Is resource available now? #{resource1.available?}"

end