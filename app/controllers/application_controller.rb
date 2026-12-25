class ApplicationController < ActionController::Base
  include Authentication

  PER_PAGE_OPTIONS = [6, 12, 18, 24, 32].freeze
  DEFAULT_PER_PAGE = 12
  # 페이지당 개수 선택을 제공하는 게시판
  PER_PAGE_SELECTABLE_CONTROLLERS = %w[blogs talks questions].freeze

  # 글이 이보다 적은 태그 페이지는 색인하지 않음 (config/sitemap.rb 에서도 사용)
  MIN_TALKS_FOR_TAG_INDEX = 5

  layout :layout

  before_action :normalize_seo_query_params
  before_action :before_init
  helper_method :default_meta_tags, :seo_noindex?

  def before_init
    @aside_blog_categories = BlogCategory.where(enable: true)
    @tags = Blog.tag_counts_on(:tags, limit: 20, order: "taggings_count desc")
  end

  def default_meta_tags
    meta_title       = @title.presence || seo_list_title || t(:default_title)
    meta_description = @meta_description.presence || seo_page_text(:descriptions) || t(:meta_description)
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
        locale: t(:og_locale)
      },
      twitter: {
        card: @meta_image.present? ? 'summary_large_image' : 'summary',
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

  # 글 상세 페이지의 title / description / og 정보
  def set_article_meta(record, image: nil)
    @title = record.title
    @meta_description = seo_excerpt(record.try(:description).presence || record.content)
    @meta_type = 'article'
    @meta_image = seo_absolute_url(image)
    # 관리자가 숨긴 글은 색인 제외
    @seo_noindex = true unless record.enable
  end

  def seo_excerpt(content, length: 155)
    text = content.respond_to?(:to_plain_text) ? content.to_plain_text : helpers.strip_tags(content.to_s)
    # ActionText 가 이미지를 [파일명.png] 형태로 바꾼 부분은 제거
    text.gsub(/\[[^\[\]]+\.(?:png|jpe?g|gif|webp|heic|heif)\]/i, ' ').squish.truncate(length)
  end

  def seo_absolute_url(url)
    return if url.blank?

    URI.join(request.base_url, url.to_s).to_s
  rescue URI::InvalidURIError
    nil
  end

  # config/locales 의 seo.titles / seo.descriptions 에서 현재 페이지 문구를 찾음
  def seo_page_text(kind)
    key = controller_name == 'intro' ? "intro_#{action_name}" : controller_name
    return unless controller_name == 'intro' || action_name == 'index'

    t("seo.#{kind}.#{key}", default: '').presence
  end

  def seo_list_title
    title = seo_page_text(:titles)
    page = params[:page].to_i
    title && page > 1 ? "#{title} (#{page}페이지)" : title
  end

  # 공통 noindex 규칙
  # 필요하면 각 컨트롤러에서 override 하거나 @seo_noindex = true 로 지정
  def seo_noindex?
    return true if @seo_noindex
    return true if %w[sessions registrations passwords].include?(controller_name)
    return true if %w[users answers user_point_logs].include?(controller_name)
    return true if %w[new create edit update].include?(action_name)
    return true if params[:no_layout].present?

    # 상세 페이지에 붙는 ?category=1&page=2 등은 canonical 로 정리되므로 색인을 막지 않음
    return false if action_name == 'show'

    # 존재하지 않는 페이지 번호 (예: ?page=999)
    list = instance_variable_get(controller_name == 'tags' ? :@talks : "@#{controller_name}")
    return true if params[:page].to_i > 1 && list.respond_to?(:empty?) && list.empty?

    # page는 제외: page 2 이상은 자기 자신을 canonical로 가지는 색인 대상 페이지
    # locale도 제외: 현재 화면 언어를 바꾸지 않으므로 canonical 로만 정리
    filter_keys = %w[q sort list_type category tag tags search search_type search_detail keyword order direction view tab per_page utf8]

    # params가 아닌 실제 URL 쿼리만 검사:
    # 컨트롤러가 기본값으로 넣는 params[:per_page], 경로 파라미터(tags/:tag) 때문에
    # 모든 목록 페이지가 noindex 되는 것을 방지
    (request.query_parameters.keys.map(&:to_s) & filter_keys).any?
  end

  # canonical에는 목록의 page(2 이상)만 허용하고 나머지 쿼리는 모두 제거
  def canonical_url_for_current_page
    url = request.base_url + request.path
    page = params[:page].to_i

    # per_page가 다르면 같은 page 번호라도 내용이 달라지므로, 그때는 목록 첫 페이지를 canonical로
    if page > 1 && action_name == 'index' && request.query_parameters["per_page"].blank?
      url += "?page=#{page}"
    end

    url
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

