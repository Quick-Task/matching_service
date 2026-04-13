require 'grpc'
require_relative 'task_pb'
require_relative 'task_services_pb'
require_relative '../config/environment'

class TaskServiceImpl < TaskService::Service
  def get_tasks(_empty, _call)
    tasks = Task.all.map do |t|
      TaskService::Task.new(
        id: t.id,
        title: t.title,
        description: t.description,
        user_id: t.user_id,
        status: t.status
      )
    end

    TaskService::TaskList.new(tasks: tasks)
  end
end

server = GRPC::RpcServer.new
server.add_http2_port('0.0.0.0:50052', :this_port_is_insecure)
server.handle(TaskServiceImpl)

puts "Task gRPC server running on 50052..."
server.run_till_terminated