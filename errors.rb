class BookingError < StandardError
end

class ResourceUnavailableError < BookingError
end

class InvalidBookingActionError < BookingError
end
