require "test_helper"

class QuestionVoteTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = User.create!(email: "vote@example.com", password: "password", name: "추천인")
    @question = Question.create!(
      title: "질문입니다", content: "본문", user: @user,
      program_language: ProgramLanguage.create!(title: "Ruby"),
      question_category: QuestionCategory.create!(title: "일반")
    )
    # 같은 번호의 이야기 글
    @talk = Talk.create!(id: @question.id, title: "이야기", content: "본문", user: @user)
  end

  test "추천은 같은 번호의 이야기가 아니라 질문에 반영된다" do
    sign_in @user
    put like_question_path(@question)

    assert_redirected_to question_path(@question)
    assert_equal 1, @question.reload.cached_votes_up
    assert_equal 0, @talk.reload.cached_votes_up
  end

  test "비추천은 질문에 반영된다" do
    sign_in @user
    put dislike_question_path(@question)

    assert_redirected_to question_path(@question)
    assert_equal 1, @question.reload.cached_votes_down
    assert_equal 0, @talk.reload.cached_votes_down
  end

  test "비로그인 추천은 로그인 페이지로 이동한다" do
    put like_question_path(@question)

    assert_redirected_to new_user_session_path
    assert_equal 0, @question.reload.cached_votes_up
  end
end
