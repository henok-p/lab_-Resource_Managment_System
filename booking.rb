
require_relative "errors"
class Booking 
  attr_reader :user,:resource,:created_at,:status
def initialize( user:, resource: )
raise ResourceUnavailableError, "Resource is already booked" unless resource.available?
 @user = user
 @resource = resource
@created_at=Time.now
@status='active'

resource.assign_booking(self)
end

def cancel 
  raise Invalid_BookingAction "Booking is already cancelled" if @status=='Cancelled'
  @status='cancelled'
  resource.clear_booking
end
 
 
end