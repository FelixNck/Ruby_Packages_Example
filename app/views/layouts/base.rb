# typed: strict
# frozen_string_literal: true

# base class all phlex layout classes should inherit from. Use with the `layout` method of a view class inherited from `Views::Base`
class Views::Layouts::Base < UIComponents::Base
  include Phlex::Rails::Helpers::TokenList
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::ContentTag
  include Phlex::Rails::Helpers::TurboFrameTag
  include Phlex::Rails::Helpers::CSPMetaTag
  include Phlex::Rails::Helpers::CSRFMetaTags
  include Phlex::Rails::Helpers::JavascriptIncludeTag
  include Phlex::Rails::Helpers::StylesheetLinkTag
  include Phlex::Rails::Helpers::AssetPath

  private

  sig { returns(String) }
  attr_reader :page_title

  sig { returns(NilClass) } # TODO: nil for now until we got an actual user or don't need this attribute
  attr_reader :current_user

  sig { returns(T.nilable(String)) }
  attr_reader :flash

  public

  sig { params(page_title: String, current_user: NilClass, flash: T.nilable(String)).void }
  def initialize(page_title:, current_user: nil, flash: nil)
    # TODO: currently not in use and fails coverage checks. Add to coverage
    # whenever we have any layout (which should inherit from this class).
    # :nocov:
    @page_title = page_title
    @current_user = current_user
    @flash = flash

    super()
    # :nocov:
  end

  sig { override.params(block: T.proc.void).void }
  # :reek:TooManyStatements
  def view_template(&block)
    # TODO: currently not in use and fails coverage checks. Add to coverage
    # whenever we have any layout (which should inherit from this class).
    # :nocov:
    doctype

    html do
      head do
        title { "#{page_title} | Ruby Vertiefung" } # TODO: get base title from I18n

        meta name: 'viewport', content: 'width=device-width,initial-scale=1'
        meta name: 'apple-mobile-web-app-capable', content: 'yes'
        meta name: 'mobile-web-app-capable', content: 'yes'

        # TODO: set correct favicon
        # meta property: 'og:image', content: asset_path('favicon-270x270-1.png')
        # meta property: 'og:image:width', content: '270'
        # meta property: 'og:image:height', content: '270'
        # meta name: 'msapplication-TileImage', content: asset_path('favicon-270x270-1.png')
        # link rel: 'shortcut icon', href: asset_path('favicon.ico')
        # link rel: 'apple-touch-icon', href: asset_path('favicon-192x192-1.png'), sizes: '192x192'
        # link rel: 'icon', type: 'image/png', href: '/icon.png', sizes: '32x32'
        # link rel: 'icon', type: 'image/png', href: '/icon.png, sizes: '192x192'
        # link rel: 'icon', type: 'image/svg', href: '/icon.svg'

        csp_meta_tag
        csrf_meta_tags

        append_to_html_head
      end

      body(&block)
    end
    # :nocov:
  end

  private

  sig { void }
  def append_to_html_head; end
end
