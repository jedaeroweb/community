class ApplicationController < ActionController::Base
  PER_PAGE_OPTIONS = [6, 12, 18, 24, 32].freeze
  DEFAULT_PER_PAGE = 12
  # 페이지당 개수 선택을 제공하는 게시판
  PER_PAGE_SELECTABLE_CONTROLLERS = %w[blogs talks questions].freeze

  layout :layout

  before_action :normalize_seo_query_params
  before_action :before_init
  helper_method :default_meta_tags, :seo_noindex?

  def before_init
    @aside_blog_categories = BlogCategory.where(enable: true)
    @tags = Blog.tag_counts_on(:tags, limit: 20, order: "taggings_count desc")
  end

  def default_meta_tags
    meta_title       = @title.presence || t(:default_title)
    meta_description = @meta_description.presence || t(:meta_description)
    meta_image       = @meta_image.presence || t(:meta_image)
    canonical        = @meta_url.presence || canonical_url_for_current_page
    og_title         = @og_title.presence || meta_title
    og_type          = @meta_type.presence || 'website'

    {
      site: t(:application_name),
      title: meta_title,
      description: meta_description,
      separator: t(:title_separator),
      reverse: true,
      canonical: canonical,
      noindex: seo_noindex?,
      follow: true,
      viewport: 'width=device-width, initial-scale=1',
      og: {
        title: og_title,
        description: meta_description,
        url: canonical,
        image: meta_image,
        type: og_type,
        site_name: t(:application_name),
        locale: I18n.locale.to_s
      },
      twitter: {
        card: 'summary_large_image',
        title: og_title,
        description: meta_description,
        image: meta_image
      }
    }
  end

  # 내부 링크에 locale 유지
  # 단, 기본 언어는 URL에 붙이지 않음
  def default_url_options(options = {})
    opts = options ? options.dup : {}

    locale = I18n.locale.to_s
    if locale != I18n.default_locale.to_s
      opts[:locale] ||= locale
    end

    opts
  end

  def layout
    if params[:no_layout]
      false
    else
      'application'
    end
  end

  protected

  # 기본 locale 제거 + page=1 제거
  # 예:
  # /products?locale=ko&page=2 -> /products?page=2
  # /products?page=1&locale=en -> /products?locale=en
  def normalize_seo_query_params
    clean = request.query_parameters.deep_dup
    changed = false

    # 기본 locale 제거
    #    if clean["locale"].to_s == I18n.default_locale.to_s
    #  clean.delete("locale")
    #  changed = true
    #end

    # page=1 제거
    if clean["page"].to_s == "1"
      clean.delete("page")
      changed = true
    end

    # 페이지당 개수: 기본값(12)이나 허용되지 않은 값이면 제거 (중복 URL 방지)
    if PER_PAGE_SELECTABLE_CONTROLLERS.include?(controller_name) && clean.key?("per_page")
      per_page = clean["per_page"].to_s
      unless PER_PAGE_OPTIONS.map(&:to_s).include?(per_page) && per_page.to_i != DEFAULT_PER_PAGE
        clean.delete("per_page")
        changed = true
      end
    end

    return unless changed

    uri = URI.parse(request.path)
    uri.query = clean.to_query.presence

    redirect_to uri.to_s, status: :moved_permanently
  end

  # 공통 noindex 규칙
  # 필요하면 각 컨트롤러에서 override 가능
  def seo_noindex?
    return true if params[:no_layout].present?
    return true if params[:sort].present?
    return true if params[:q].present?

    if controller_name == "tags"
      tag = ActsAsTaggableOn::Tag.find_by(name: params[:tag])

      return true if tag.blank?
      return true if tag.taggings_count.to_i < 5
    end

    # page는 제외: page 2 이상은 자기 자신을 canonical로 가지는 색인 대상 페이지
    filter_keys = %w[list_type category locale tag tags search search_type search_detail keyword order direction view tab per_page utf8]

    # params가 아닌 실제 URL 쿼리만 검사:
    # 컨트롤러가 기본값으로 넣는 params[:per_page], 경로 파라미터(tags/:tag) 때문에
    # 모든 목록 페이지가 noindex 되는 것을 방지
    (request.query_parameters.keys.map(&:to_s) & filter_keys).any?
  end

  # canonical에는 locale(비기본 언어만) + page(2 이상만)만 허용
  # 나머지 sort/filter/q 등은 제거
  def canonical_url_for_current_page
    allowed = {}

    # per_page가 다르면 같은 page 번호라도 내용이 달라지므로, 그때는 목록 첫 페이지를 canonical로
    page = params[:page].to_i
    allowed[:page] = page if page > 1 && request.query_parameters["per_page"].blank?

    locale = params[:locale].presence&.to_s
    if locale.present? && locale != I18n.default_locale.to_s
      allowed[:locale] = locale
    end

    uri = URI.parse(request.base_url + request.path)
    uri.query = allowed.to_query.presence
    uri.to_s
  end

  def current_ability
    @current_ability ||= UserAbility.new(current_user)
  end

  rescue_from CanCan::AccessDenied do |exception|
    redirect_to new_user_session_path, :notice => t(:login_first)
  end

  def verify_turnstile
    token = params["cf-turnstile-response"]
    return false if token.blank?

    uri = URI("https://challenges.cloudflare.com/turnstile/v0/siteverify")
    response = Net::HTTP.post_form(uri, {
      "secret" => ENV["TURNSTILE_SECRET_KEY"],
      "response" => token,
      "remoteip" => request.remote_ip
    })

    json = JSON.parse(response.body)
    json["success"] == true
  end
end

