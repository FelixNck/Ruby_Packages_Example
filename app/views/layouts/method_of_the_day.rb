# typed: strict
# frozen_string_literal: true

# layout for the homepage part of the app. Adds the homepage javascript to the head, rendering the react app
class Views::Layouts::MethodOfTheDay < Views::Layouts::Base
  private

  sig { void }
  def append_to_html_head
    stylesheet_link_tag 'tailwind', 'data-turbo-track': 'reload'
    stylesheet_link_tag 'methodoftheday'
    javascript_include_tag 'methodoftheday', type: 'module'
  end
end
