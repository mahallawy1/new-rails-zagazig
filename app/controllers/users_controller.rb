class UsersController < ApplicationController
  def index
    @users = ["abdoo", "salah", "ahmed", "mahalawy"]
  end
end