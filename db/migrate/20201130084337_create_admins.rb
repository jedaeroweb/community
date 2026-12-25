class CreateAdmins < ActiveRecord::Migration[6.0]
  def change
    create_table :admins do |t|
      t.string :email, null: false, limit: 100
      t.string :name, null: false, limit: 100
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


      t.boolean :enable, null: false, default: true
      t.timestamps null: false
    end

    add_index :admins, :email, unique: true
  end
end
