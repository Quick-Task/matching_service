require 'bundler/setup'
require 'grpc'

require_relative 'user_pb'
require_relative 'user_services_pb'

class UserClient
  def initialize
    @stub = UserService::Stub.new(
      'user_service:50051',
      :this_channel_is_insecure
    )
  end

  def get_user(user_id)
    request = UserRequest.new(id: user_id)
    @stub.get_user(request)
  rescue GRPC::BadStatus => e
    puts "Error gRPC: #{e.message}"
    nil
  end
end