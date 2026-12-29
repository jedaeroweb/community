require "test_helper"

class SeoTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(email: "seo@example.com", password: "password", name: "작성자")
    @talk = create_talk("첫 번째 이야기")
  end

  test "목록 페이지는 고유한 제목과 h1을 가진다" do
    get talks_path
    assert_response :success
    assert_select "title", /이야기마당/
    assert_select "h1", 1
    assert_no_noindex
  end

  test "글 페이지의 h1, description, og 정보는 글 내용을 따른다" do
    get talk_path(@talk)
    assert_response :success
    assert_select "h1", text: @talk.title, count: 1
    assert_select "meta[name=description][content=?]", "본문 내용"
    assert_select "meta[property='og:type'][content=article]"
  end

  test "글 페이지 canonical은 쿼리를 제거하고 색인을 막지 않는다" do
    get talk_path(@talk, page: 2, category: 1)
    assert_select "link[rel=canonical][href=?]", talk_url(@talk), count: 1
    assert_no_noindex
  end

  test "JSON-LD는 사용자 입력을 이스케이프한다" do
    title = "</script><script>alert(1)</script>"
    get talk_path(create_talk(title))
    assert_not_includes response.body, "<script>alert(1)"
    data = JSON.parse(css_select("script[type='application/ld+json']").first.text)
    assert_equal title, data["headline"]
  end

  test "질문 JSON-LD는 작성자 url과 답변 추천수를 포함한다" do
    question = create_question
    answerer = User.create!(email: "answer@example.com", password: "password", name: "답변자", url: "https://example.com")
    answer = Answer.create!(question: question, user: answerer, content: "답변")
    answer.liked_by @user

    get question_path(question)
    entity = JSON.parse(css_select("script[type='application/ld+json']").first.text)["mainEntity"]
    assert_equal user_url(@user), entity["author"]["url"]
    assert_equal 0, entity["upvoteCount"]
    suggested = entity["suggestedAnswer"].first
    assert_equal "https://example.com", suggested["author"]["url"]
    assert_equal 1, suggested["upvoteCount"]
  end

  test "답변이 없는 질문은 QAPage를 출력하지 않는다" do
    get question_path(create_question)
    assert_response :success
    assert_not_includes response.body, "QAPage"
  end

  test "JSON-LD 작성자 url로 쓰는 회원 페이지가 열린다" do
    get user_path(@user)
    assert_response :success
    assert_not_includes response.body, @user.email

    @user.update!(enable: false)
    get user_path(@user)
    assert_response :not_found
  end

  test "숨긴 글, 필터 목록, 빈 페이지, 로그인 페이지는 noindex" do
    [talk_path(create_talk("숨긴 글", enable: false)), talks_path(list_type: "list"),
     talks_path(page: 999), tag_path(tag: "없는태그"), new_user_session_path, new_user_password_path].each do |path|
      get path
      assert_response :success, path
      assert_select "meta[name=robots][content*=noindex]", { count: 1 }, path
      assert_select "link[rel=canonical]", { count: 1 }, path
    end
  end

  test "feed는 format 없이도 RSS를 반환한다" do
    get "/feed"
    assert_response :success
    assert_equal "application/rss+xml", response.media_type
    item = Nokogiri::XML(response.body).at_xpath("//item")
    assert_equal talk_url(@talk), item.at_xpath("guid").text
  end

  private

  def create_question
    Question.create!(title: "질문입니다", content: "본문", user: @user,
                     program_language: ProgramLanguage.create!(title: "Ruby"),
                     question_category: QuestionCategory.create!(title: "일반"))
  end

  def create_talk(title, **attributes)
    Talk.create!(title: title, content: "<div>본문 내용</div>", user: @user, **attributes)
  end

  def assert_no_noindex
    assert_select "meta[name=robots][content*=noindex]", 0
  end
end
