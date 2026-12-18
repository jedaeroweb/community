module ApplicationHelper
  # 리치텍스트(Trix) 본문 출력
  # - 에디터로 작성된 HTML 본문(이미지 첨부 포함)은 ActionText 렌더링 그대로 출력
  # - 예전 평문 본문은 줄바꿈 유지를 위해 simple_format 으로 출력
  def render_rich_content(rich_text)
    return '' if rich_text.blank?

    if rich_text.body.fragment.source.element_children.any?
      rich_text.to_s
    else
      simple_format(rich_text.to_plain_text)
    end
  end

  def list_param(lparam)
    lparam[:controller] = nil
    lparam[:action] = nil
    lparam[:id] = nil

    return lparam
  end

  def show_param(lparam)
    return lparam
  end

  def link_to_home
    link_to('홈', root_path, :title => '홈으로')
  end

  def sl_get_thumb(url, type = 'origin')

    if type == 'origin'
      return url
    end

    case type
    when 'large'
      prefix = 'large_thumb'
    when 'medium'
      prefix = 'medium_thumb'
    when 'small'
      prefix = 'small_thumb'
    end

    url.gsub(File.basename(url), prefix + '_' + File.basename(url))
  end

  def actionNameChange(action_name)
    case action_name
    when 'index'
      return t(:action_index)
    when 'complete'
      return t(:action_new)
    when 'edit'
      return t(:action_edit)
    when 'show'
      return t(:action_show)
    else
    end
  end

  def current_controller(aa)
    if aa.include?(params[:controller])
      return 'class="current"'
    end
  end

  def display_use_trans(use)
    if use
      return t(:use)
    else
      return t(:not_use)
    end
  end

  def manage_width(model)
    if can?(:delete, model) && can?(:update, model)
      return 'style=width:170px;'
    else
      return 'style=width:90px'
    end
  end

  def display_payment_method(accounts)
    payment_method = []

    accounts.each do |account|
      unless account.cash.zero?
        payment_method.push(t(:cash));
      end

      unless account.credit.zero?
        payment_method.push(t(:credit));
      end

      unless account.point.zero?
        payment_method.push(t(:point));
      end
    end

    return payment_method.uniq.join(',')
  end

  def get_dt_format(date)
    return I18n.l date.to_date
  end

  def user_search_type_check(type, default = false)
    if default
      match = true
    else
      match = false
    end

    if params[:search_field].present?
      if params[:search_field] == type
        match = true
      else
        match = false
      end
    end

    if match
      return 'checked="checked"'
    else
      return ''
    end
  end

  def display_user_photo(current_user)
    if current_user.user_pictures.present?
      return image_tag(current_user.user_pictures[0].picture.tiny_thumb.url, { alt: current_user.name, height: 30,width: 30,class: 'rounded-circle d-none d-lg-inline-block'})
     else
       return raw('<i class="material-icons">person</i>');
     end
  end

  def display_company_photo(current_company)
    if current_company.company_pictures.present?
      return image_tag(current_company.company_pictures[0].picture.tiny_thumb.url, { alt: current_company.title, height: 30,width: 30,class: 'rounded-circle d-none d-lg-inline-block'})
    else
      return raw('<i class="material-icons">company</i>');
    end
  end
end
