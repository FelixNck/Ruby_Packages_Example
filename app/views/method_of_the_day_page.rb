# typed: strict
# frozen_string_literal: true

# view rendering the react app by providing the entrypoint html
# element it gets mounted to in /app/javascript/src/MethodOfTheDay.tsx
class Views::MethodOfTheDayPage < Views::Base
  sig { override.void }
  def view_template
    div id: 'backend-app-root'
  end

  private

  sig { returns(T.class_of(Views::Layouts::Base)) }
  def layout
    Views::Layouts::MethodOfTheDay
  end


  sig { override.returns(String) }
  def page_title
    'MethodOfTheDay' # TODO: get this from I18n
  end

end
