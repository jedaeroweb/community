class TagsController < ApplicationController
  # GET /tags
  # GET /tags.json
  def index
    if params[:tag].present?

      if params[:search_detail].present?
        session[:search_detail]=1
      else
        if params[:search_summary].present?
          session.delete(:search_detail)
        end
      end

      if params[:list_type].present?
        if params[:list_type]=='list'
          session[:talk_list_type]='list'
        else
          session[:talk_list_type]='module'
        end
      end


      @title = "##{params[:tag]}"
      @meta_description = t('seo.tag_description', tag: params[:tag])

      talks = Talk.where(enable: true).tagged_with(params[:tag])
      @talk_count = talks.count
      @talks = talks.order(id: :desc).page(params[:page]).per(params[:per_page].presence || 12)
      # @blogs = Blog.tagged_with(params[:tag]).page(params[:page]).per(15)
      #@blog_categories=BlogCategory.where(:leaf=>true).where(:enable=>true)
    else
      @talk_count=0
    end

    @seo_noindex = true if @talk_count < MIN_TALKS_FOR_TAG_INDEX
  end

  def default_render
    render "/talks/#{action_name.to_s}"
  end


  private


  # Use callbacks to share common setup or constraints between actions.
  def set_tag
    @tag = Tag.find(params[:id])
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def tag_params
    params.require(:tag).permit(:id,:title,tag_content_attributes: [:content])
  end
end
