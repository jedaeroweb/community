class CreateUsers < ActiveRecord::Migration[6.0]
  def change
    create_table :users do |t|
      t.string :email, null:false, limit: 200
      t.string :name
      t.string :encrypted_password, null: false, limit: 60

      ## Recoverable

      ## Rememberable
      t.datetime :remember_created_at

      ## Trackable
      t.integer  :sign_in_count, default: 0
      t.datetime :current_sign_in_at
      t.datetime :last_sign_in_at
      t.string   :current_sign_in_ip
      t.string   :last_sign_in_ip


      ## Lockable
      t.integer  :failed_attempts, :default => 0
      t.string   :unlock_token
      t.datetime :locked_at


      t.integer :user_pictures_count, null: false, default: 0
      t.integer :blogs_count, null: false, default: 0
      t.integer :companies_count, null: false, default: 0
      t.integer :contacts_count, null: false, default: 0
      t.integer :questions_count, null: false, default: 0
      t.integer :answers_count, null: false, default: 0
      t.integer :talks_count, null: false, default: 0
      t.integer :markets_count, null: false, default: 0
      t.integer :jobs_count, null: false, default: 0

      t.integer :point, null: false, default: 3000

      t.string :phone
      t.string :address
      t.string :url
      t.date :birthday

      t.boolean :enable, null: false, default: true
      t.timestamps null: false
    end

    add_index :users, :email, unique: true
    add_index :users, :unlock_token, unique: true
  end
end
