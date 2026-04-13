require 'grpc'
require_relative '../../grpc/task_services_pb'
require_relative '../../grpc/task_pb'

require 'net/http'
require 'uri'
require 'json'

class MatchesController < ApplicationController
  def create
    stub = TaskService::Stub.new(
      'task_service:50052',
      :this_channel_is_insecure
    )

    tasks = stub.get_tasks(Empty.new)

    task_exists = tasks.tasks.any? { |t| t.id == params[:task_id] }

    raise "Task no existe" unless task_exists

    match = Match.create!(
      user_id: params[:user_id],
      task_id: params[:task_id],
      status: "accepted"
    )

    uri = URI("http://chat_service:3000/messages")

    Net::HTTP.post(
      uri,
      {
        content: "Chat creado automáticamente",
        user_id: params[:user_id],
        match_id: match.id
      }.to_json,
      { "Content-Type" => "application/json" }
    )

    puts "EVENT: task_accepted -> #{match.to_json}"

    render json: match
  end
end