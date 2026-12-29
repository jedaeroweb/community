Rails.application.routes.draw do
  root 'home#index'
  get 'feed',:to=>'home#feed', defaults: { format: 'rss' }
  resources :comments, only: [:create, :destroy]

  resources :blogs do
    member do
      put 'like', to: 'blogs#upvote'
      put 'dislike', to: 'blogs#downvote'
    end
  end

  resources :notices do
    member do
      put 'like', to: 'notices#upvote'
      put 'dislike', to: 'notices#downvote'
    end
  end

  resources :talks do
    member do
      put 'like', to: 'talks#upvote'
      put 'dislike', to: 'talks#downvote'
    end
  end

  resources :questions do
    member do
      put 'like', to: 'questions#upvote'
      put 'dislike', to: 'questions#downvote'
    end
    resources :answers
  end

  resources :galleries
  resources :markets
  resources :jobs
  resources :user_point_logs

  #intro
  get 'intro', :to=>'intro#index', as: 'intro'
  get 'privacy', :to=>'intro#privacy', as: 'privacy'
  get 'agreement', :to=>'intro#agreement', as: 'agreement'
  get 'mypage',:to=>'users#index', as: 'mypage'
  get 'tags/:tag', to: 'tags#index', as: :tag

  # 회원 인증
  scope 'users', module: 'users' do
    get 'login', to: 'sessions#new', as: :new_user_session
    post 'login', to: 'sessions#create', as: :user_session
    delete 'logout', to: 'sessions#destroy', as: :destroy_user_session

    # 소셜 로그인. 경로는 config/initializers/omniauth.rb 의 path_prefix 와 같아야 한다.
    %w[kakao naver twitter facebook apple google_oauth2 github].each do |provider|
      match "auth/#{provider}", to: 'omniauth_callbacks#passthru', as: "user_#{provider}_omniauth_authorize", via: [:get, :post]
      match "auth/#{provider}/callback", to: 'omniauth_callbacks#create', as: "user_#{provider}_omniauth_callback", via: [:get, :post]
    end

    resource :password, only: [:new, :create, :edit, :update], as: :user_password
    resource :registration, path: '', path_names: { new: 'new' }, only: [:new, :create, :edit, :update, :destroy], as: :user_registration
  end
  # 공개 회원 페이지 (구조화 데이터의 작성자 url)
  resources :users, only: [:show], constraints: { id: /\d+/ }
  get '/login', to: 'users/sessions#new', as: :login_redirect
  delete '/logout', to: 'users/sessions#destroy', as: :logout_redirect

  # 관리자 인증
  scope 'admins', module: 'admins' do
    get 'login', to: 'sessions#new', as: :new_admin_session
    post 'login', to: 'sessions#create', as: :admin_session
    delete 'logout', to: 'sessions#destroy', as: :destroy_admin_session
  end

  # 관리자
  scope 'admin', module: 'admin', as: 'admin' do
    root to: 'home#index'

    resources :admins
    resources :users
    resources :galleries
    resources :markets
    resources :jobs
    resources :talks
    resources :galleries
    resources :blogs
    resources :comments
    resources :notices
    resources :questions
    resources :answers
    resources :blogs
    resources :blog_categories
  end
end
