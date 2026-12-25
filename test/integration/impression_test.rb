require "test_helper"

class ImpressionTest < ActionDispatch::IntegrationTest
  BROWSER = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/140.0 Safari/537.36"

  setup do
    @user = User.create!(email: "writer@example.com", password: "password", name: "작성자")
    @talk = Talk.create!(title: "이야기", content: "본문", user: @user)
  end

  test "모든 글 종류의 조회를 기록한다" do
    language = ProgramLanguage.create!(title: "Ruby")
    records = [
      @talk,
      Notice.create!(title: "공지", content: "본문"),
      Job.create!(title: "구인", content: "본문", user: @user),
      Market.create!(title: "장터", content: "본문", user: @user),
      Question.create!(title: "질문", content: "본문", user: @user, program_language: language, question_category: QuestionCategory.create!(title: "일반")),
      Blog.create!(title: "강좌", content: "본문", user: @user, program_language: language, blog_category: BlogCategory.create!(title: "분류"))
    ]

    records.each do |record|
      visit_page polymorphic_path(record)
      assert_response :success, record.class.name
      assert_equal 1, record.view_count, record.class.name
    end
  end

  test "같은 IP 는 한 번, 다른 IP 는 따로 센다" do
    2.times { visit_page talk_path(@talk) }
    assert_equal 2, @talk.impressions.count
    assert_equal 1, @talk.view_count

    visit_page talk_path(@talk), ip: "203.0.113.9"
    assert_equal 2, @talk.view_count
  end

  test "목록에 조회수가 표시된다" do
    3.times { |i| visit_page talk_path(@talk), ip: "203.0.113.#{i + 1}" }
    get talks_path(list_type: "list")
    assert_select "td.text-end", text: "3"
  end

  test "로그인한 회원과 요청 정보를 기록하고 민감한 값은 가린다" do
    sign_in_as @user
    visit_page talk_path(@talk, page: 2, token: "secret")
    impression = @talk.impressions.sole
    assert_equal @user, impression.user
    assert_equal({ "page" => "2", "token" => "[FILTERED]" }, impression.reload.params.to_h)
  end

  test "봇은 세지 않는다" do
    visit_page talk_path(@talk), agent: "Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)"
    visit_page talk_path(@talk), agent: "Mozilla/5.0 (compatible; Yeti/1.1; +https://naver.me/spd)"
    visit_page talk_path(@talk), agent: ""
    assert_equal 0, @talk.impressions.count
  end

  test "글을 지우면 조회 기록도 지워진다" do
    visit_page talk_path(@talk)
    assert_difference -> { Impression.count }, -1 do
      @talk.destroy!
    end
  end

  private

  def visit_page(path, ip: "198.51.100.1", agent: BROWSER)
    get path, headers: { "REMOTE_ADDR" => ip, "User-Agent" => agent }
  end
end
