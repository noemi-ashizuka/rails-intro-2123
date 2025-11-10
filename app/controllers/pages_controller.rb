class PagesController < ApplicationController

  def home

  end

  def about
    # the (get "about", to: "pages#about", as: :about) is taking me to this controller action
    # this will display the html file inside views/pages/about.html.erb
  end

  def contact
    @members = ["sylvain", "doug", "sasha", "scooter", "noemi", "gary"]

    # /contact?member=gary
    if params[:member]
      @members = @members.select { |member| member.start_with?(params[:member]) }
    end
    # raise
    # use raise to debug
  end
end
