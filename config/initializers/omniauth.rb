OmniAuth.config.path_prefix = '/users/auth'
OmniAuth.config.allowed_request_methods = [:post, :get]
OmniAuth.config.on_failure = ->(env) { Users::OmniauthCallbacksController.action(:failure).call(env) }

previous_before_request_phase = OmniAuth.config.before_request_phase
OmniAuth.config.before_request_phase = -> (env) do
  previous_before_request_phase.call(env) if previous_before_request_phase
  env['rack.session.options']['same_site'] = 'None'
  env['rack.session.options']['secure'] = true
end

Rails.application.config.middleware.use OmniAuth::Builder do
  provider :github, ENV['GITHUB_KEY'], ENV['GITHUB_SECRET']
  provider :facebook, ENV['FACEBOOK_APP_ID'], ENV['FACEBOOK_APP_SECRET']
  provider :google_oauth2, ENV['GOOGLE_CLIENT_ID'], ENV['GOOGLE_CLIENT_SECRET']
  provider :twitter, ENV['TWITTER_KEY'], ENV['TWITTER_SECRET'], scope: 'email'
  provider :apple, ENV['CLIENT_ID'], '', {
    scope: 'email name',
    team_id: ENV['TEAM_ID'],
    key_id: ENV['KEY_ID'],
    pem: ENV['PRIVATE_KEY']
  }
end
