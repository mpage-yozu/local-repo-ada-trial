class RoomsController < ApplicationController
  def index = @rooms = Room.all

  def show = @room = Room.find(params[:id])
end
