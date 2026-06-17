# typed: strict
# frozen_string_literal: true

# controller has one action rendering the react app
class HomepageController < ApplicationController
  sig { void }
  def index
    render Views::MethodOfTheDayPage.new
  end
end
