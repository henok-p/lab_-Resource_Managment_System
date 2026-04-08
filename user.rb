class User 
  attr_reader :id, :name , :role
  def initialize( id:, name: , role: )
   @name=name
   @role=role
   @id= Float(id)
  end
  
  
end

