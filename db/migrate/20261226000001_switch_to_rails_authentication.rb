# 기존 bcrypt 해시는 has_secure_password 와 형식이 같으므로 컬럼 이름만 바꾸면 비밀번호가 그대로 유지된다.
class SwitchToRailsAuthentication < ActiveRecord::Migration[8.1]
  def change
    rename_column :users, :encrypted_password, :password_digest
    rename_column :admins, :encrypted_password, :password_digest

    # 더 이상 쓰지 않는 컬럼
    remove_index :users, :unlock_token, unique: true
    remove_column :users, :unlock_token, :string
    remove_column :users, :failed_attempts, :integer, default: 0
    remove_column :users, :locked_at, :datetime, precision: nil
    remove_column :users, :remember_created_at, :datetime, precision: nil
    remove_column :admins, :remember_created_at, :datetime, precision: nil

    create_table :sessions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :ip_address
      t.string :user_agent
      t.boolean :remember_me, null: false, default: false
      t.timestamps
    end

    create_table :admin_sessions do |t|
      t.references :admin, null: false, foreign_key: true
      t.string :ip_address
      t.string :user_agent
      t.boolean :remember_me, null: false, default: false
      t.timestamps
    end
  end
end
