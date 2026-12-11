AuthenticationProvider.create!(name: 'kakao')
AuthenticationProvider.create!(name: 'twitter')
AuthenticationProvider.create!(name: 'google_oauth2')
AuthenticationProvider.create!(name: 'apple')
AuthenticationProvider.create!(name: 'facebook')
AuthenticationProvider.create!(name: 'naver')
AuthenticationProvider.create!(name: 'github')

Admin.create!(:id => 1, :email => 'admin1@jedaeroweb.co.kr', :name => '잠자는사자', :password => 'a12345', :password_confirmation => 'a12345')

User.create!(:id => 1, :email => 'user1@jedaeroweb.co.kr', :name => '잠자는사자', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "01.jpg")) }], 'url'=>'https://www.sleepinglion.pe.kr')
User.create!(:id => 2, :email => 'user2@jedaeroweb.co.kr', :name => '국뽕', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "02.jpg")) }])
User.create!(:id => 3, :email => 'company1@jedaeroweb.co.kr', :name => '임민형', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "03.jpg")) }])
User.create!(:id => 4, :email => 'company2@jedaeroweb.co.kr', :name => '김종근', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "04.jpg")) }])
User.create!(:id => 5, :email => 'company3@jedaeroweb.co.kr', :name => '알콜중독자', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "05.jpg")) }])
User.create!(:id => 6, :email => 'company4@jedaeroweb.co.kr', :name => '호갱갱갱', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "06.jpg")) }])
User.create!(:id => 7, :email => 'company5@jedaeroweb.co.kr', :name => '저장강박증', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "07.jpg")) }], 'url'=>'https://www.jingyu.pe.kr')
User.create!(:id => 8, :email => 'company6@jedaeroweb.co.kr', :name => '예쁜간호사', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "08.jpg")) }], 'url'=>'https://www.seonmi.pe.kr')
User.create!(:id => 9, :email => 'company7@jedaeroweb.co.kr', :name => '회사7', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "09.jpg")) }])
User.create!(:id => 10, :email => 'company8@jedaeroweb.co.kr', :name => '회사8', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "10.jpg")) }])
User.create!(:id => 11, :email => 'company9@jedaeroweb.co.kr', :name => '회사9', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "11.jpg")) }])
User.create!(:id => 12, :email => 'user12@jedaeroweb.co.kr', :name => '코딩하는곰', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "12.jpg")) }])
User.create!(:id => 13, :email => 'user13@jedaeroweb.co.kr', :name => '야근요정', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "13.jpg")) }])
User.create!(:id => 14, :email => 'user14@jedaeroweb.co.kr', :name => '버그사냥꾼', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "14.jpg")) }])
User.create!(:id => 15, :email => 'user15@jedaeroweb.co.kr', :name => '커피중독', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "15.jpg")) }])
User.create!(:id => 16, :email => 'user16@jedaeroweb.co.kr', :name => '깃허브장인', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "16.jpg")) }])
User.create!(:id => 17, :email => 'user17@jedaeroweb.co.kr', :name => '리팩토링', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "17.jpg")) }])
User.create!(:id => 18, :email => 'user18@jedaeroweb.co.kr', :name => '세미콜론', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "18.jpg")) }])
User.create!(:id => 19, :email => 'user19@jedaeroweb.co.kr', :name => '무한루프', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "19.jpg")) }])
User.create!(:id => 20, :email => 'user20@jedaeroweb.co.kr', :name => '널포인터', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "20.jpg")) }])
User.create!(:id => 21, :email => 'user21@jedaeroweb.co.kr', :name => '스택오버플로', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "21.jpg")) }])
User.create!(:id => 22, :email => 'user22@jedaeroweb.co.kr', :name => '주니어개발자', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "22.jpg")) }])
User.create!(:id => 23, :email => 'user23@jedaeroweb.co.kr', :name => '시니어흉내', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "23.jpg")) }])
User.create!(:id => 24, :email => 'user24@jedaeroweb.co.kr', :name => '레일즈입문', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "24.jpg")) }])
User.create!(:id => 25, :email => 'user25@jedaeroweb.co.kr', :name => 'PHP장인', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "25.jpg")) }])
User.create!(:id => 26, :email => 'user26@jedaeroweb.co.kr', :name => '자바스크립트러', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "26.jpg")) }])
User.create!(:id => 27, :email => 'user27@jedaeroweb.co.kr', :name => '리눅스덕후', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "27.jpg")) }])
User.create!(:id => 28, :email => 'user28@jedaeroweb.co.kr', :name => '맥북유저', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "28.jpg")) }])
User.create!(:id => 29, :email => 'user29@jedaeroweb.co.kr', :name => '서버지킴이', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "29.jpg")) }])
User.create!(:id => 30, :email => 'user30@jedaeroweb.co.kr', :name => '데이터베이스', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "30.jpg")) }])
User.create!(:id => 31, :email => 'user31@jedaeroweb.co.kr', :name => '프론트엔드', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "31.jpg")) }])
User.create!(:id => 32, :email => 'user32@jedaeroweb.co.kr', :name => '백엔드', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "32.jpg")) }])
User.create!(:id => 33, :email => 'user33@jedaeroweb.co.kr', :name => '풀스택꿈나무', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "33.jpg")) }])
User.create!(:id => 34, :email => 'user34@jedaeroweb.co.kr', :name => '도커고래', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "34.jpg")) }])
User.create!(:id => 35, :email => 'user35@jedaeroweb.co.kr', :name => '클라우드구름', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "35.jpg")) }])
User.create!(:id => 36, :email => 'user36@jedaeroweb.co.kr', :name => '알고리즘', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "36.jpg")) }])
User.create!(:id => 37, :email => 'user37@jedaeroweb.co.kr', :name => '퇴근하고싶다', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "37.jpg")) }])
User.create!(:id => 38, :email => 'user38@jedaeroweb.co.kr', :name => '월요병', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "38.jpg")) }])
User.create!(:id => 39, :email => 'user39@jedaeroweb.co.kr', :name => '코드리뷰어', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "39.jpg")) }])
User.create!(:id => 40, :email => 'user40@jedaeroweb.co.kr', :name => '오픈소스', :password => 'a12345', :password_confirmation => 'a12345',user_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "users", "40.jpg")) }])


Role.create!(id: 1, title: '전체관리자', role: 'super_administrator')
Role.create!(id: 2, title: '관리자', role: 'administrator')
Role.create!(id: 3, title: '보조관리자', role: 'sub_administrator')
Role.create!(id: 4, title: '운영자', role: 'operator')
Role.create!(id: 5, title: '보조운영자', role: 'sub_operator')
Role.create!(id: 6, title: '알바생', role: 'reader')

RoleAdmin.create!(role_id: 1, admin_id: 1)

ProgramLanguage.create!(id: 1,:title=>'공통',:link=>nil,:enable=>1)
ProgramLanguage.create!(id: 2,:title=>'ruby',:link=>'https://www.ruby-lang.org/',:enable=>1)
ProgramLanguage.create!(id: 3,:title=>'PHP',:link=>'https://www.php.net/',:enable=>1)
ProgramLanguage.create!(id: 4,:title=>'javascript',:link=>nil,:enable=>1)
ProgramLanguage.create!(id: 5,:title=>'python',:link=>'https://www.python.org/',:enable=>1)
ProgramLanguage.create!(id: 6,:title=>'java',:link=>'https://www.java.com/',:enable=>1)
ProgramLanguage.create!(id: 7,:title=>'CSS',:link=>nil,:enable=>1)

ProgramCategory.create!(id: 1, program_language_id: 2,:title=>'Ruby on Rails',:link=>'https://rubyonrails.org/')
ProgramCategory.create!(id: 2, program_language_id: 2,:title=>'Sinatra',:link=>'https://rubyonrails.org/')
ProgramCategory.create!(id: 3, program_language_id: 3,:title=>'laravel',:link=>'https://laravel.com/')
ProgramCategory.create!(id: 4, program_language_id: 3,:title=>'Wordpress',:link=>'https://wordpress.org/')
ProgramCategory.create!(id: 5, program_language_id: 3,:title=>'Mediawiki',:link=>'https://www.mediawiki.org/wiki/MediaWiki')
ProgramCategory.create!(id: 6, program_language_id: 3,:title=>'Codeigniter',:link=>'https://codeigniter.com/')
ProgramCategory.create!(id: 7, program_language_id: 3,:title=>'Pure PHP')
ProgramCategory.create!(id: 8, program_language_id: 4,:title=>'Boostrap',:link=>'https://getbootstrap.com/',:main=>false)
ProgramCategory.create!(id: 9, program_language_id: 4,:title=>'Jquery',:link=>'https://jquery.com/',:main=>false)


AddressLevel.create!(id: 1, title: '광역시,도')
AddressLevel.create!(id: 2, title: '시,군')
AddressLevel.create!(id: 3, title: '구')
AddressLevel.create!(id: 4, title: '동,면')

Address.create!(id: 1, parent_address_id: 0, title: '서울특별시', address_level_id: 1)
Address.create!(id: 2, parent_address_id: 0, title: '경기도', address_level_id: 1)
Address.create!(id: 3, parent_address_id: 0, title: '강원도', address_level_id: 1)
Address.create!(id: 4, parent_address_id: 0, title: '충청북도', address_level_id: 1)
Address.create!(id: 5, parent_address_id: 0, title: '충청남도', address_level_id: 1)
Address.create!(id: 6, parent_address_id: 0, title: '전라북도', address_level_id: 1)
Address.create!(id: 7, parent_address_id: 0, title: '전라남도', address_level_id: 1)
Address.create!(id: 8, parent_address_id: 0, title: '경상북도', address_level_id: 1)
Address.create!(id: 9, parent_address_id: 0, title: '경상남도', address_level_id: 1)
Address.create!(id: 10, parent_address_id: 0, title: '제주도특별자치도', address_level_id: 1)
Address.create!(id: 11, parent_address_id: 0, title: '부산광역시', address_level_id: 1)
Address.create!(id: 12, parent_address_id: 0, title: '인천광역시', address_level_id: 1)
Address.create!(id: 13, parent_address_id: 0, title: '대구광역시', address_level_id: 1)
Address.create!(id: 14, parent_address_id: 0, title: '광주광역시', address_level_id: 1)
Address.create!(id: 15, parent_address_id: 0, title: '대전광역시', address_level_id: 1)
Address.create!(id: 16, parent_address_id: 0, title: '울산광역시', address_level_id: 1)
Address.create!(id: 17, parent_address_id: 0, title: '세종특별자치시', address_level_id: 1)

Address.create!(parent_address_id: 1, title: '종로구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '중구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '용산구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '성동구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '광진구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '동대문구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '중랑구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '성북구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '강북구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '도봉구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '노원구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '은평구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '서대문구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '마포구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '양천구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '강서구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '구로구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '금천구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '영등포구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '동작구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '광악구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '서초구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '강남구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '송파구', address_level_id: 2)
Address.create!(parent_address_id: 1, title: '강동구', address_level_id: 2)



Address.create!(parent_address_id: 2, title: '수원시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '성남시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '의정부시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '안양시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '부천시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '광명시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '동두천시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '평택시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '안산시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '고양시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '과천시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '구리시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '남양주시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '오산시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '시흥시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '군포시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '의왕시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '하남시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '용인시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '파주시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '이천시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '김포시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '화성시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '광주시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '양주시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '포천시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '여주시', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '연천군', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '가평군', address_level_id: 2)
Address.create!(parent_address_id: 2, title: '양평군', address_level_id: 2)


Address.create!(parent_address_id: 3, title: '춘천시', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '원주시', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '강릉시', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '동해시', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '태백시', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '속초시', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '삼척시', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '홍천군', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '횡성군', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '영월군', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '평창군', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '정선군', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '철원군', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '화천군', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '양구군', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '인제군', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '고성군', address_level_id: 2)
Address.create!(parent_address_id: 3, title: '영양군', address_level_id: 2)


Address.create!(parent_address_id: 4, title: '청주시', address_level_id: 2)
Address.create!(parent_address_id: 4, title: '충주시', address_level_id: 2)
Address.create!(parent_address_id: 4, title: '제천시', address_level_id: 2)
Address.create!(parent_address_id: 4, title: '보은군', address_level_id: 2)
Address.create!(parent_address_id: 4, title: '옥천군', address_level_id: 2)
Address.create!(parent_address_id: 4, title: '영동군', address_level_id: 2)
Address.create!(parent_address_id: 4, title: '증평군', address_level_id: 2)
Address.create!(parent_address_id: 4, title: '진천군', address_level_id: 2)
Address.create!(parent_address_id: 4, title: '괴산군', address_level_id: 2)
Address.create!(parent_address_id: 4, title: '음성군', address_level_id: 2)
Address.create!(parent_address_id: 4, title: '단양군', address_level_id: 2)


Address.create!(parent_address_id: 5, title: '천안시', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '공주시', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '보령시', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '아산시', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '서산시', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '논산시', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '계룡시', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '당진시', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '금산군', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '부여군', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '서천군', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '청양군', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '홍성군', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '예산군', address_level_id: 2)
Address.create!(parent_address_id: 5, title: '태안군', address_level_id: 2)


Address.create!(parent_address_id: 6, title: '전주시', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '군산시', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '익산시', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '정음시', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '남원시', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '김제시', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '완주군', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '진안군', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '무주군', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '장수군', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '임실군', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '순창군 ', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '고창군', address_level_id: 2)
Address.create!(parent_address_id: 6, title: '부안군 ', address_level_id: 2)


Address.create!(parent_address_id: 7, title: '목포시', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '여수시', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '순천시', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '나주시', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '광양시', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '담양군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '곡성군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '구례군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '고흥군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '보성군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '화순군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '장흥군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '강진군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '해남군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '염암군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '무안군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '함평군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '영광군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '장성군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '완도군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '진도군', address_level_id: 2)
Address.create!(parent_address_id: 7, title: '신안군', address_level_id: 2)


Address.create!(parent_address_id: 8, title: '포항시', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '경주시', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '김천시', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '안동시', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '구미시', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '영주시', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '영천시', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '상주시', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '문경시', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '경산시', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '군위군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '의성군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '청송군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '영양군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '영덕군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '청도군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '고령군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '성주군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '칠곡군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '예천군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '봉화군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '울진군', address_level_id: 2)
Address.create!(parent_address_id: 8, title: '울릉군', address_level_id: 2)

Address.create!(parent_address_id: 9, title: '창원시', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '진주시', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '통영시', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '사천시', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '김해시', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '밀양시', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '거제시', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '양산시', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '의령군', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '함안군', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '창녕군', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '고성군', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '남해군', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '하동군', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '산청군', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '함양군', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '거창군', address_level_id: 2)
Address.create!(parent_address_id: 9, title: '합천군', address_level_id: 2)

Address.create!(parent_address_id: 10, title: '제주시', address_level_id: 2)
Address.create!(parent_address_id: 10, title: '서귀포시', address_level_id: 2)


Address.create!(parent_address_id: 11, title: '중구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '서구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '동구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '영도구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '부산진구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '동래구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '남구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '북구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '강서구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '햐운대구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '사하구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '금정구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '연제구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '수영구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '사상구', address_level_id: 2)
Address.create!(parent_address_id: 11, title: '기장군', address_level_id: 2)

Address.create!(parent_address_id: 12, title: '중구', address_level_id: 2)
Address.create!(parent_address_id: 12, title: '동구', address_level_id: 2)
Address.create!(parent_address_id: 12, title: '미추홀구', address_level_id: 2)
Address.create!(parent_address_id: 12, title: '연수구', address_level_id: 2)
Address.create!(parent_address_id: 12, title: '남동구', address_level_id: 2)
Address.create!(parent_address_id: 12, title: '부평구', address_level_id: 2)
Address.create!(parent_address_id: 12, title: '계양구', address_level_id: 2)
Address.create!(parent_address_id: 12, title: '서구', address_level_id: 2)
Address.create!(parent_address_id: 12, title: '강화군', address_level_id: 2)
Address.create!(parent_address_id: 12, title: '옹진군', address_level_id: 2)

Address.create!(parent_address_id: 13, title: '중구', address_level_id: 2)
Address.create!(parent_address_id: 13, title: '동구', address_level_id: 2)
Address.create!(parent_address_id: 13, title: '서구', address_level_id: 2)
Address.create!(parent_address_id: 13, title: '남구', address_level_id: 2)
Address.create!(parent_address_id: 13, title: '북구', address_level_id: 2)
Address.create!(parent_address_id: 13, title: '수성구', address_level_id: 2)
Address.create!(parent_address_id: 13, title: '달서구', address_level_id: 2)
Address.create!(parent_address_id: 13, title: '달성군', address_level_id: 2)

Address.create!(parent_address_id: 14, title: '동구', address_level_id: 2)
Address.create!(parent_address_id: 14, title: '서구', address_level_id: 2)
Address.create!(parent_address_id: 14, title: '남구', address_level_id: 2)
Address.create!(parent_address_id: 14, title: '북구', address_level_id: 2)
Address.create!(parent_address_id: 14, title: '광산구', address_level_id: 2)

Address.create!(parent_address_id: 15, title: '동구', address_level_id: 2)
Address.create!(parent_address_id: 15, title: '중구', address_level_id: 2)
Address.create!(parent_address_id: 15, title: '서구', address_level_id: 2)
Address.create!(parent_address_id: 15, title: '유성구', address_level_id: 2)
Address.create!(parent_address_id: 15, title: '대덕구', address_level_id: 2)

Address.create!(parent_address_id: 16, title: '중구', address_level_id: 2)
Address.create!(parent_address_id: 16, title: '남구', address_level_id: 2)
Address.create!(parent_address_id: 16, title: '동구', address_level_id: 2)
Address.create!(parent_address_id: 16, title: '뷱구', address_level_id: 2)
Address.create!(parent_address_id: 16, title: '울주군', address_level_id: 2)

Address.create!(parent_address_id: 17, title: '세종특별자치시', address_level_id: 2)

Notice.create!(created_at: '2026-11-25 10:34:00', updated_at: '2026-11-25 10:34:00', id: 1, title: 'Rails 커뮤니티 홈페이지가 생겼어요',content: 'Rails 커뮤니티 홈페이지가 개장했습니다.  많은 관심 부탁드려요')
Notice.create!(created_at: '2026-11-26 09:10:00', updated_at: '2026-11-26 09:10:00', id: 2, title: '레일즈 강좌 시작',content: '레일즈 강좌를 시작합니다. 초보자도 쉽게 레일즈를 배워보아요')
Notice.create!(created_at: '2026-11-27 22:24:00', updated_at: '2026-11-27 22:24:00', id: 3, title: '홈페이지 업데이트',content: '계속적인 업데이트를 시행해고 있습니다.
다들 더욱더많은 참여 부탁드려요~
')


BlogCategory.create!(id: 1, title: '설치,설정')
BlogCategory.create!(id: 2, title: '제작')
BlogCategory.create!(id: 3, title: '테스트')
BlogCategory.create!(id: 4, title: '배포')

Blog.create!(created_at: '2026-10-21 13:50:00', updated_at: '2026-10-21 13:50:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "01.jpg")) }, id: 1, user_id: 1, program_language_id: 2, blog_category_id:1, title: '루비 설치 방법', content: '
루비 온 레일즈 프로그램을 설치하려면 당연히 루비 부터 설치해야 됩니다.
          이름부터가 루비 온 레일즈로 루비로 만들어진 프레임워크입니다.
          루비를 설치하기 위해서는 여러 선택지가 존재하며 각 OS마다 약간의 차이가 있습니다.

  리눅스나 맥이라면 해당 패키지관리자(apt,brew)를 이용하여 설치하면 되겠지만 이상하게 애네들도 버전이 낮아서 이걸로는 영 못 쓰겠더라고요
  그러고 보면 ruby뿐 아니라 nodejs도 그런데 nodejs도 기본 패키지 대신 nvm을 써서 설치하는 것처럼
  ruby도 rvm이 있습니다.(요즘엔 renv가 더 좋은듯?)

  이렇듯 기본 패키지 관리자로도 설치할수 있지만 버전이 낮아서 많은 문제가 있는만큼
  renv,rvm 을 이용한 설치방법을 설명해드리겠습니다.

')
Blog.create!(created_at: '2026-10-22 11:19:00', updated_at: '2026-10-22 11:19:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "02.jpg")) }, id: 2, user_id: 2, program_language_id: 2, blog_category_id:1, title: 'gem,bundler', content: '
rubygem(Gem)이란 루비에서 지원하는 패키지 시스템으로 명령어만 입력하면 인터넷에서 자동으로 프로그램을 받아서 설치를 해줍니다.

명령어는 gem으로

인스톨시에는 gem install 패키지명
업데이트시에는 gem update 패키지명
삭제시에는 gem uninstall 패키지명


레일즈에서는 이를 통해서 의존성 프로그램들을 설치하는데 예를 들면
gem install rails를 실행하면 레일즈가 설치됩니다.
그후에 "rails new app이름"  명령어를 실행하면 레일즈 app이 해당 이름으로 설치됩니다.


일일히 귀찮게 gem설치를 할수 없기에 한번에 해결해주는 프로그램이 있는데 bundler라는 프로그램입니다.
bundler는 gem의 의존성관리를 위한 프로그램으로
<code>gem install bundler</code>
이렇게 입력하고 실행하여 설치합니다.

이렇게 설치하면 bundle이란 명령어가 생성되며
<code>bundle install</code>을 통해 한번에 여러 gem 프로그램들을 설치할수 있습니다.
최상위 폴더를 보면 Gemfile파일이 있는데 여기에 필요프로그램을 기술하면 알아서 설치를 해주는 것입니다.

bundle install, bundle update 명령어를  통해 일괄적으로 처리가 가능합니다.
이를 통해 Rails App에 필요한 프로그램들을  설치하여 배치시 의존성 문제를 쉽게 처리할수 있습니다.')
Blog.create!(created_at: '2026-10-23 10:55:00', updated_at: '2026-10-23 10:55:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "03.jpg")) }, id: 3, user_id: 3, program_language_id: 2, blog_category_id:1, title: '루비온레일즈 소개,설치 방법', content: '
웹개발을 하다보면 손이 가는게 한두가지가 아닙니다.
처음에는 재미로 배우면서 한다지만  계속적인 많고 반복적인 작업이 개발자를 더욱 괴롭게했습니다.
이렇게 반복적인 웹개발 패턴으로 괴로워하는 개발자를 구원하는 광명이 비추었으니
그 이름은 "Ruby On Rails"  줄여서 RoR, Rails(레일즈) 라고 합니다.

웹개발의 이런 어려움을 통합으로 해결해주는 "프레임워크"입니다.
프레임워크라는 생소한 단어가 나왔습니다만
건축으로 치면  뼈대를 제공한다고 보면 되겠습니다.
우리는 이 뼈대위에서 작업을하면 그 뼈대를 만들기 위해 들이는 노력(고통?)을 들이지 않아도 되어
보다 편하고 빠르게 결과물을 얻을수 있는것이지요
물론 레일즈 전에도 이런 프레임워크가 없던것은 아닙니다.
하지만 레일즈 처럼 깔끔하고 통합적으로 처리해주던 프레임워크는 그전까지 없었습니다.

레일즈가 나온후에 반응 역시 폭발적으로
그동안 그리 관심받지 못했던 Ruby언어의 관심과 사용이 급증했으며(레일즈는 Ruby란 언어로 제작되었고 Ruby를 사용하여 계속적으로 작업하게됩니다)
이에 영감을 받은 다른 언어버젼 프레임워크들도 등장하게 됩니다.
PHP버젼 Rails라 할수있는 CakePHP가 대표적이며 Laravel도 비슷한점이 너무 많음을 볼수 있습니다.
그밖에 그 뒤로 나온 프레임워크들은 거의 다 영향을 받았지요
어떤가요? Ruby On Rails를 더욱더 배워보고 싶지 않은가요?

그럼 지금 바로 시작해봐요

공식 홈페이지는 여기고요
https://rubyonrails.org/


윈도우나 맥에서에서 레일즈를 설치하기
여기를 이용하면 한번에 설치가 되어서 정말 편리 합니다.

https://www.railsinstaller.org


리눅스에서 레일즈 설치하기
리눅스에서 레일즈  설치하기는 정말  쉽습니다.
단지 루비와 젬만 설치되어 있으면  됩니다.

gem install rails


이렇게 해서 레일즈가  설치되었다면   IDE설치를 하면  되겠습니다.
물론 레일즈는 IDE 없이도 기본  텍스트  편집기로도 아무 문제 없이  사용할수 있지만  그래도  있으면 훨씬  편리하겠지요

https://code.visualstudio.com/
대세 에디터인 VSCode를 다운받고에서 ruby,rails 플러그인 다운받아 설피하면 됩니다.

 IDE가  설치되었다면 New Rail Project를 실행하면 새로운 레일즈  프로젝트가  생성되고요
 그냥 명렁어 줄에서 하려면 새로운  프로젝트를 만들 디렉토리로 이동후

 rails new  프로젝트명
 을 치시면  됩니다.

 이렇게  프로젝트 생성후에는 IDE에서 server 관련 탭으로 가면 해당  프로젝트 서버를  실행시킬수 있으며
 명렁어로는 ./bin/rails server를  실행시키면 개발 서버가 실행되므로 이를 이용하여 개발을 해 나가면  됩니다.

 기본적으로 서버는 3000번 포트를 이용하게 되어있으므로(물론 바꾸면 바꾼대로)  서버 실행후 웹 브라우져로
 http://localhost:3000  로 접속되면 레일즈 설치가 완료  된것입니다.
')
Blog.create!(created_at: '2026-10-24 09:31:00', updated_at: '2026-10-24 09:31:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "04.jpg")) }, id: 4, user_id: 4, program_language_id: 2, blog_category_id:1, title: 'rake migrate', content: 'rake는 레일즈의 여러 필요작업들을 처리해주는 명령어로 어느 책에서 봤던것 처럼 든든한 조수를 데리고 작업하는 것과 같은 느낌입니다.
rake(조수) 이것(옵션) 처리해줘  하는 식으로 명령어를 주면 레일즈를 제작, 배치 하면서 처리해야 하는 일들을 편리하게 처리해 줍니다.

migrate 지금은 다른 프레임워크들도 사용하여 얼마간 익숙한 개념일것이라고 생각됩니다.
레일즈의 마이그레이션은 역시 든든한 조수인 rake에 의해 처리 됩니다.
레일즈의 경우 DB접속 정보는 /config/database.yml에서 관리되며
SQLite의 경우 이런식으로 구성되어 있습니다.

# SQLite. Versions 3.8.0 and up are supported.
#   gem install sqlite3
#
#   Ensure the SQLite 3 gem is defined in your Gemfile
#   gem \'sqlite3\'
#
default: &default
  adapter: sqlite3
  pool: <%= ENV.fetch("RAILS_MAX_THREADS") { 5 } %>
  timeout: 5000

development:
  <<: *default
  database: db/development.sqlite3

# Warning: The database defined as "test" will be erased and
# re-generated from your development database when you run "rake".
# Do not set this db to the same as development or production.
test:
  <<: *default
  database: db/test.sqlite3

production:
  <<: *default
  database: db/production.sqlite3


이렇게 접속설정이 문제 없이되어있는 경우 rake를 통해서
DB 생성,삭제, 마이그레이션(table생성,수정), 시작데이터 입력 등을 처리할수 있습니다.

rake db:drop  => rake DB 삭제해줘
rake db:create  => rake, DB 만들어줘
rake db:migrate => rake, 마이그레션 해줘
rake db:seed    => rake, 시작 데이터 입력 해줘

이런 식으로 rake를 이용하여 DB생성, 마이그레이션, 시작데이터 입력을 처리할 수 있습니다.
시작데이터 입력(rake db:seed)은 /db/seed.rb에서 관리되며 모델을 이용하여 초기 데이터 생성을 처리합니다.
')
Blog.create!(created_at: '2026-10-25 22:45:00', updated_at: '2026-10-25 22:45:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "05.jpg")) }, id: 5, user_id: 5, program_language_id: 2, blog_category_id:1, title: 'npm, yarn',content: 'npm, yarn은 bundler와 마찬가지로 패키지 설치를 도와주는 프로그램입니다.
bundler와 거의 유사하며 bundler가 ruby에서 사용되는것이라면 npm,yarn은 nodejs에서 사용됩니다.')
Blog.create!(created_at: '2026-10-26 21:21:00', updated_at: '2026-10-26 21:21:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "06.jpg")) }, id: 6, user_id: 6, program_language_id: 2, blog_category_id:1, title: '개발서버 설치설정', content: '개발서버는 특별히 설치, 설정 할것이 없습니다.
서버 시작은 프로젝트 폴더로 이동
<code>$cd 프로젝트폴더명</code>

후에 ./bin/rails server
<code>$ ./bin/rails server</code>
를 실행해주면 실행 됩니다.


안되는 경우는 보통
1. bundler install이 되지 않았거나
2. npm, yarn  install이 되지 않았거나
3. 마이그레이션이 있다면 마이그레션이 맞게 진행 되어야 하며
4. 다른 곳에서 이미 포트를 사용하고 있는 경우입니다.

그러므로 서버가 잘 돌아가게 설정해주려면 이미 배운 것처럼


bundler install
<code>$bundler install</code>


npm 또는 yarn  install
<code>$npm install</code>
<code>$yarn install</code>


마이그레이션
<code>$rake db:create</code>
<code>$rake db:migrate</code>
<code>$rake db:seed</code>

실행 한 후에 서버 시작을 실행해주면 됩니다.')
Blog.create!(created_at: '2026-10-27 20:57:00', updated_at: '2026-10-27 20:57:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "07.jpg")) }, id: 7, user_id: 7, program_language_id: 2, blog_category_id:1, title: '실서버 설치설정', content: '실서버에서 설치 설정은
보통 passenger패키지를 통해서 이루어 지며
해당 내용 여기서 설명하기 보다 이곳을 참고해주세요')
Blog.create!(created_at: '2026-10-28 17:19:00', updated_at: '2026-10-28 17:19:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "08.jpg")) }, id: 8, user_id: 8, program_language_id: 2, blog_category_id:4, title: 'git', content: 'git은 프로그램 버전관리 도구로 알려져 있으며 프로그램개발에서 빠질수 없는 너무나 중요한 것입니다.')
Blog.create!(created_at: '2026-10-29 16:55:00', updated_at: '2026-10-29 16:55:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "09.jpg")) }, id: 9, user_id: 9, program_language_id: 2, blog_category_id:4, title: '카피스트라노(capistrano)를 이용한 자동 배포',
             content: "
웹프로그래머를 괴롭히는 또 하나의 과정은 배포(deploy) 입니다.
배포 역시 처음엔 처음이라 어려워서 힘들지만 익숙해진 후에도 반복적일이 프로그래머의 정신을 황폐하게 만드는 작업이였지요.
배포의 과정은 보통 이런 식이였지요
로칼에서 작업한것을 FTP나 버전관리시스템에 올리고 서버에 접속하여 서버에서 필요한 수 많은 여러 작업을 해주고 재시작을 해야겠지요
레일즈의 경우는 보통 배치시 서버에서 bundle update, rake db:migrate, rake assets:precompile등의 작업을 해주어야 되지요
이런 반복적인일은 자동화의  필요성이 절실해집니다.
그래서 만들어진 프로그램 카피스트라노(capistrano)를 소개합니다.
이제 카피스트라노를 이용하면 저런 과정 필요없이 단 한줄의 명령어
cap productioin deploy

만 치면 배치는 완료됩니다.

카피스트라노 역시 Gem으로 설치하면 됩니다.
최상위 Gemfile 아래 내용을 입력하고

group :development, :test do
  gem 'capistrano', '~> 3.0'
  gem 'capistrano-bundler'
  gem 'capistrano-rails', '~> 1.0.0'
end

bundle update를 쳐주면 카피스트라노가 설치됩니다.
잘 설치되었다면 cap 명령어가 생겼을겁니다.
cap install 을 쳐주면 내 레일즈 어플에 설정 파일이 생성됩니다.

우선 최상위에 Capfile은 사용할 기능 모듈 로드에 관한 내용인데

require 'capistrano/bundler'
require 'capistrano/rails/assets'
require 'capistrano/rails/migrations'

보통은 이 세가지만 있으면 될 듯합니다.
주석을 제거해주세요~
다음은 config/deploy.rb의 내용을 봐야하는데
여기가 거의 모든 설정을 처리하는 파일입니다.
참 많은 내용이 있습니다만 역시 보통 사용시 필요한 부분만 보겠습니다.

set :application, '어플리케이션 이름'
set :repo_url, '레포지터리 경로'
set :branch, '브랜치명'
set :deploy_to, '서버에 배치될 경로'
# set :scm, :git
# set :format, :pretty
# set :log_level, :debug
set :pty, true
set :linked_files, %w{config/database.yml .env}
set :linked_dirs, %w{bin log tmp/pids tmp/cache tmp/sockets public/assets}


처음은 어플리케이션이름, 레포지터리 경로, 브랜치명, 서버에 배치될 경로를 적고
밑에 linked_files, linked_dirs에는 공유될 파일, 디렉토리를 적습니다.
보통 버젼이 바뀌어도 안 바뀔 파일, 디렉토리, 임시파일등을 적어주면 됩니다.

config/deploy 디렉토리에는
production.rb  staging.rb 두 파일이 있는데
그 안에는 접속에 필요한 사용자명, 서버명등을 넣으면 됩니다.

이렇게 준비를 마치면  이제 카피스트라노를 이용한 배치 설정을 마친것입니다.
이제 단순한 반복작업은 카피스트라노에게 맡기십시오

cap production deploy
단 한줄만 치면 배치가 끝납니다.

혹시나 한번에 안되거나 더 많은 내용을 알고 싶다면
카피스트라노 홈페이지(https://www.capistranorb.com)를 방문해보세요

이제 배포시 반복작업을 없애주는 카피스트라노로 한번에 자동배포 하세요
 ")

QuestionCategory.create!(id: 1, title: '서버 설치,설정')
QuestionCategory.create!(id: 2, title: '프레임워크, 패키지 설치, 설정')
QuestionCategory.create!(id: 3, title: '함수,기능, Controller')
QuestionCategory.create!(id: 4, title: 'HTML, CSS, Javascript')
QuestionCategory.create!(id: 5, title: 'Database,Model,ORM')
QuestionCategory.create!(id: 6, title: '기타')

Question.create!(created_at: '2026-10-27 20:57:00', updated_at: '2026-10-27 20:57:00', id: 1, program_language_id: 3, question_category_id: 4, user_id: 24, title: 'PHP에서 HTML로 나온 화면 출력을 PDF로 다운로드 받게 하려면?', content: '
안녕하십니까.

현재 PHP로 개발중입니다. 출력된 하면을 PDF로 생성하고 싶습니다.
출력된 화면의 html태그 그대로 PDF로 만들고 싶습니다.

그래서 검색해보면 나오는 "jspdf" 나  "html2canvas" 를 이용한 소스로 테스트를 진행해봤는데,
변환이 되지 않아서 혹시 잘못한 부분이 있을까 해서 질문 드려 봅니다
')
Answer.create!(created_at: '2026-10-28 17:19:00', updated_at: '2026-10-28 17:19:00',  user_id: 5, question_id: 1, content: '
PDF로 출력 하려면  wkhtmltopdf가 제일 좋습니다.
')
Question.create!(created_at: '2026-10-28 17:19:00', updated_at: '2026-10-28 17:19:00', id: 2, program_language_id: 3, question_category_id: 4, user_id: 14, title: '워드프레스 테마 수정했는데 업데이트하면 날라가요', content: '
테마 파일을 직접 수정했는데 테마 업데이트 하니까 다 사라졌어요.
header.php 랑 style.css 에서 메뉴 디자인이랑 로고 부분을 꽤 많이 고쳤었는데
관리자 화면에서 업데이트 버튼 한번 눌렀더니 원래대로 돌아가버렸습니다.
백업도 안해놔서 다시 작업해야 되는데, 다음부터는 어떻게 해야 업데이트해도 안 날라갈까요?
')
Answer.create!(created_at: '2026-10-30 00:58:00', updated_at: '2026-10-30 00:58:00', user_id: 37, question_id: 2, content: '차일드 테마를 만들어서 수정하세요. style.css 에 Template: 부모테마폴더명 만 적으면 됩니다.')
Question.create!(created_at: '2026-10-29 16:55:00', updated_at: '2026-10-29 16:55:00', id: 3, program_language_id: 3, question_category_id: 4, user_id: 26, title: 'jquery나 자바스크립트 소스코드 노출 방지방법?', content: '
자바스크립트로 만든 소스 이렇게 쓰여 있으면 소스 확인할 수 있잖아요?
js파일 소스코드를 노출시키지 않는 방법이 있나요?
')
Answer.create!(created_at: '2026-10-30 15:31:00', updated_at: '2026-10-30 15:31:00',  user_id: 7, question_id: 3, content: '그런거 없습니다. 컴파일된 언어도 다 푸는 마당에 뭔 자바스크립트소스를 그리 감추려 합니까?')
Question.create!(created_at: '2026-10-30 15:31:00', updated_at: '2026-10-30 15:31:00', id: 4, program_language_id: 1, question_category_id: 3, user_id: 19, title: 'HTML화면을 PDF로 전환, 다운받게하기', content: '
HTML화면을 PDF로 출력하여 다운로드 받게 하고 싶은데 어떻게 해야 될까요??
견적서 화면을 HTML 로 만들어놨는데 "PDF 다운로드" 버튼을 누르면 화면 그대로 PDF 파일로 받게 하고 싶습니다.
브라우저 인쇄에서 PDF 로 저장하는건 사용자들이 어려워해서요.
표랑 한글 폰트가 깨지지 않게 나와야 합니다.
')
Answer.create!(created_at: '2026-10-31 20:49:00', updated_at: '2026-10-31 20:49:00', user_id: 40, question_id: 4, content: 'HTML PDF로 만들기 wkhtmltopdf가 제일 좋습니다.
해당 프로그램 프로그램별로 확장프로그램도 있어서 골라 쓰면 됩니다~
')
Question.create!(created_at: '2026-10-31 14:07:00', updated_at: '2026-10-31 14:07:00', id: 5, program_language_id: 5, question_category_id: 2, user_id: 3, title: 'pip install 권한 에러', content: '
pip install 하면 externally-managed-environment 에러가 나옵니다.')
Answer.create!(created_at: '2026-11-01 21:46:00', updated_at: '2026-11-01 21:46:00', user_id: 26, question_id: 5, content: '최근 리눅스 배포판은 시스템 파이썬에 직접 설치를 막아놨습니다.
python -m venv .venv 로 가상환경 만들고 그 안에서 설치하세요.')
Question.create!(created_at: '2026-11-01 13:43:00', updated_at: '2026-11-01 13:43:00', id: 6, program_language_id: 3, question_category_id: 4, user_id: 25, title: ' 폼 검사 문의 드립니다. ', content: '
현재 HTML 폼 입력란이 많아서 테스트 할 때마다 계속 입력하고 테스트 할 수가 없는데
어떻게 하시는지 궁금합니다.
')
Answer.create!(created_at: '2026-11-02 12:12:00', updated_at: '2026-11-02 12:12:00',  user_id: 6, question_id: 6, content: '
웹개발에서 진짜 중요한 문제지요.
할 때 마다 테스트 할 수도 없고요. 그래서 귀찮아서 안하게 되고 문제 생겨도 찾아내지 못하지요
그래서 자동 테스트 도구가 있습니다.

셀레늄이라고 하고요
https://www.seleniumhq.org/

이것을 이용한 파생프로그램들도 각 언어별로 다 있고요, 엄청 많습니다.
브라우저 플러그 인으로도 있고요

저는 그중에 하나인 이거를 https://webdriver.io/ 씁니다.
이 부분만으로도 많이 공부해야되고요, 대신 한번 해놓으면 다음부터는 자동으로 테스트 할 수 있습니다.
')
Question.create!(created_at: '2026-11-02 11:12:00', updated_at: '2026-11-02 11:12:00', id: 7, program_language_id: 2, question_category_id: 3, user_id: 17, title: 'php DOM, innerHTML같은 기능 없나요? ', content: '
PHP DOM으로 HTML문서의 특정 엘러먼트 안에 다른 문서의 내용을 넣고 싶습니다.
즉 자바스크립트의 innerHTML같은 기능이 필요합니다.

그런데 innerHTML은 고사하고 2개의 문서를 불러와서 넣는것도 안되는군요
아예 경고 메세지로 다른 파일의 엘러먼트 삽입은 안된다고 하네요

PHP로는 두개의 문서를 DOM으로 합칠 방법이 없는건가요??
이런 문제 해결했던분 가르쳐 주세요



PS. getElementById도 안되서 죽을 고생했었는데 알고보니 PHP에서는 DTD가 포함된 문서만 getElementById 기능이 된다는군요, 경고 메세지도 안뜨고... 망할. 근데 이번 거는 해결방법이 있을지 막막하네요,  원래 안되는건지.........
')
Answer.create!(created_at: '2026-11-03 14:16:00', updated_at: '2026-11-03 14:16:00', user_id: 37, question_id: 7, content: '$dom->createDocumentFragment() 이렇게 처리하면 됩니다.')
Question.create!(created_at: '2026-11-03 10:48:00', updated_at: '2026-11-03 10:48:00', id: 8, program_language_id: 1, question_category_id: 6, user_id: 9, title: '커밋 메시지 잘못 썼는데 수정 가능한가요', content: '
방금 커밋한 메시지에 오타가 있어요.
"로그인 기능 추가" 라고 써야 되는데 "로그인 기능 추기" 라고 커밋해버렸습니다.
아직 push 는 안한 상태인데요, 이거 커밋을 지우고 다시 해야 되나요?
아니면 메시지만 고치는 방법이 있을까요?
')
Answer.create!(created_at: '2026-11-04 12:45:00', updated_at: '2026-11-04 12:45:00', user_id: 32, question_id: 8, content: 'git commit --amend 하면 마지막 커밋 메시지를 수정할수 있습니다. 아직 push 안했을때만 쓰세요.')
Question.create!(created_at: '2026-11-04 09:24:00', updated_at: '2026-11-04 09:24:00', id: 9, program_language_id: 2, question_category_id: 6, user_id: 16, title: '레일즈 아직 배울만 한가요?', content: '
주변에서 레일즈는 한물갔다고 하는데 지금 배워도 괜찮을까요?
루비 문법이 마음에 들어서 레일즈로 게시판까지 만들어봤는데 재미있더라고요.
그런데 취업 사이트 보면 자바, 스프링 공고가 대부분이고 레일즈는 거의 없네요.
계속 레일즈 공부해도 될지, 지금이라도 다른 걸로 바꿔야 할지 고민입니다.
')
Answer.create!(created_at: '2026-11-04 19:34:00', updated_at: '2026-11-04 19:34:00', user_id: 40, question_id: 9, content: '깃허브, 쇼피파이, 에어비앤비 다 레일즈로 돌아갑니다. 1인 개발, 스타트업에서는 여전히 최고 생산성입니다.
국내 구인은 적은게 사실이니 다른 언어 하나는 같이 하시는걸 추천합니다.')
Question.create!(created_at: '2026-11-05 22:38:00', updated_at: '2026-11-05 22:38:00', id: 10, program_language_id: 4, question_category_id: 4, user_id: 38, title: 'addEventListener 가 두번씩 실행돼요', content: '
버튼 한번 클릭했는데 이벤트가 두번 실행됩니다.
<code>document.querySelector("#save").addEventListener("click", function(){ console.log("save"); });</code>
처음 페이지 들어갔을때는 한번만 찍히는데 다른 페이지 갔다가 다시 돌아오면 두번, 세번 이렇게 늘어나요.
레일즈 7 에서 기본 설정 그대로 쓰고 있습니다.
')
Answer.create!(created_at: '2026-11-07 00:35:00', updated_at: '2026-11-07 00:35:00', user_id: 20, question_id: 10, content: '이벤트 등록 코드가 두번 실행된거죠. 터보 쓰시면 turbo:load 마다 등록되서 중복될수 있습니다.
Stimulus 컨트롤러로 옮기시면 이런 문제가 없어집니다.')
Question.create!(created_at: '2026-11-06 21:14:00', updated_at: '2026-11-06 21:14:00', id: 11, program_language_id: 2, question_category_id: 5, user_id: 11, title: 'counter_cache 값이 안 맞아요', content: '
comments_count 가 실제 댓글 수랑 다르게 나옵니다.
<code>belongs_to :article, counter_cache: true</code>
이렇게 설정했고 새로 다는 댓글은 숫자가 잘 올라갑니다.
그런데 예전 글들은 댓글이 5개 있는데 0 으로 나오거나, 댓글 지운 글은 숫자가 그대로 남아있어요.
값을 다시 맞추려면 어떻게 해야 하나요?
')
Answer.create!(created_at: '2026-11-08 01:25:00', updated_at: '2026-11-08 01:25:00', user_id: 34, question_id: 11, content: 'counter_cache 를 나중에 추가했거나 delete 로 지운 경우 안 맞을수 있습니다.
Article.find_each { |a| Article.reset_counters(a.id, :comments) } 로 다시 계산하세요.')
Question.create!(created_at: '2026-11-07 20:50:00', updated_at: '2026-11-07 20:50:00', id: 12, program_language_id: 3, question_category_id: 5, user_id: 35, title: 'mysql 한글 깨짐 문제', content: '
DB에 저장한 한글이 ??? 로 나옵니다.
PHP 에서 PDO 로 INSERT 하는데 영어랑 숫자는 잘 들어가고 한글만 ??? 로 저장됩니다.
phpMyAdmin 으로 직접 넣은 한글은 화면에 잘 나오는데 PHP 로 넣은것만 깨지네요.
<code>$pdo = new PDO("mysql:host=localhost;dbname=test", $user, $pass);</code>
HTML 에는 meta charset utf-8 넣어놨습니다. 어디를 확인해봐야 할까요?
')
Answer.create!(created_at: '2026-11-08 18:12:00', updated_at: '2026-11-08 18:12:00', user_id: 17, question_id: 12, content: '테이블과 연결 모두 utf8mb4 로 맞추세요.
PDO 연결시 dsn 에 charset=utf8mb4 넣는것 잊지 마시고요.')



Gallery.create!(created_at: '2026-11-30 17:58:00', updated_at: '2026-11-30 17:58:00', user_id: 29, title: '멋진나1', content: '멋진나1',:photo=>File.open(Rails.root.join("public", "images", "1.jpg")))
Gallery.create!(created_at: '2026-12-01 16:34:00', updated_at: '2026-12-01 16:34:00', user_id: 30, title: '멋진나2', content: '멋진나2',:photo=>File.open(Rails.root.join("public", "images", "2.jpg")))
Gallery.create!(created_at: '2026-12-02 15:10:00', updated_at: '2026-12-02 15:10:00', user_id: 31, title: '멋진나3', content: '멋진나3',:photo=>File.open(Rails.root.join("public", "images", "3.jpg")))
Gallery.create!(created_at: '2026-12-03 14:46:00', updated_at: '2026-12-03 14:46:00', user_id: 32, title: '멋진나4', content: '멋진나4',:photo=>File.open(Rails.root.join("public", "images", "4.jpg")))
Gallery.create!(created_at: '2026-12-04 13:22:00', updated_at: '2026-12-04 13:22:00', user_id: 33, title: '멋진나5', content: '멋진나1',:photo=>File.open(Rails.root.join("public", "images", "1.jpg")))
Gallery.create!(created_at: '2026-12-05 11:51:00', updated_at: '2026-12-05 11:51:00', user_id: 34, title: '멋진나6', content: '멋진나2',:photo=>File.open(Rails.root.join("public", "images", "2.jpg")))
Gallery.create!(created_at: '2026-12-06 10:27:00', updated_at: '2026-12-06 10:27:00', user_id: 35, title: '멋진나7', content: '멋진나3',:photo=>File.open(Rails.root.join("public", "images", "3.jpg")))
Gallery.create!(created_at: '2026-12-07 09:03:00', updated_at: '2026-12-07 09:03:00', user_id: 36, title: '멋진나8', content: '멋진나4',:photo=>File.open(Rails.root.join("public", "images", "4.jpg")))


Talk.create!(created_at: '2026-10-06 17:33:00', updated_at: '2026-10-06 17:33:00', id: 1,  user_id: 34, title: '북한의 현실과 반대인 정식명칭, 코미디', content: '
사실상 "왕정"인 북한의 정식명칭은 "조선 민주주의 인민 공화국"이다
애네들 하는 짓과 정식명칭과의 거리를 생각하면 코미디가 떠로 없다
"민주주의","인민","공화국"  ㅋㅋㅎ

현실에 맞게 바꿀 이름
"조선 독재 김씨 왕국"
')
Talk.create!(created_at: '2026-10-07 16:09:00', updated_at: '2026-10-07 16:09:00', id: 2,  user_id: 35, title: '바이브 코딩으로 간단한 웹게임 만들어 봤어요', tag_list: '바이브코딩,웹게임,쿠팡,지옥체험', content: '
바이브 코딩으로 만든 웹게임
쿠팡 알바 체험 게임입니다. 

https://sorter.jedaeroweb.co.kr
')
Talk.create!(created_at: '2026-10-08 15:45:00', updated_at: '2026-10-08 15:45:00', id: 3, user_id: 40, title: '하드디스크 정리하다가 10년전 소스 발견', tag_list: '추억, 저장강박증', content: '
10년전에 만든 PHP 소스 열어봤는데
mysql_query 에 변수 그대로 넣고 있네요 ㅋㅋㅋ
그래도 그때 그 사이트 아직 돌아가고 있다는게 함정
')
Talk.create!(created_at: '2026-10-09 14:21:00', updated_at: '2026-10-09 14:21:00', id: 4, user_id: 19, title: 'IIS제한 있었네요', tag_list: '서버, IIS', content: '
저는 원래 서버나 데스크탑이나 리눅스를 사용해왔고 따라서 Apache,Nginx등을 사용했지만
어쩔수 없이 윈도우를 쓰게될경우 웹서버로는 윈도우 기본 제공인 IIS를 사용해왔습니다.
제어판/프로그램 추가에서 따로 IIS선택해서 설치해야되긴 하지만 &quot;웹플랫폼 관리자&quot;와 같이 쓸경우에는 편하고 좋다고 생각했습니다. 그래서 IIS도 추천하기도 하고 했는데....

그런데!....

서버제품(Windows Server)이 아닌 데스크탑제품(windows7,8,10)의 IIS에는 접속제한이 있던것이였습니다.
찾아보니 최대 접속이 10개로 되어있다고 합니다.
어쩐지 테스트할때도 &quot;서비스 사용할 수 없음&quot;이 한번씩 뜨더라니....&nbsp;

그럼 데스크탑일때는 숫자라도 맞게 표시되면 좋았을꺼를...&nbsp;&nbsp; 저거는 왜 저리 해놨는지 모르겠습니다.
생각해보니 &quot;서버용&quot; 제품이 그래서 따로 있었구나 했습니다.&nbsp; 이렇게 생각하면 제가 바보 같지만...
리눅스에서 무제한으로 웹서버를 쓰던 저에게는 아직도 이해가 안되는 정책이긴 합니다.
이제 윈도우도 무료정책도 많이 쓰는것 같던데 웹서버에는 아직도 무료로 갈 생각이 별로 없나봅니다.
아직까지는 데스크탑용 윈도우에서는 IIS는 개발,테스트 용도로만 사용해야겠습니다.
한때 &quot;IIS도 좋구나&quot; 생각했던 저의 짝사랑이 깨지는 순간이였습니다
MS야 이제 데탑,서버 구분없이 통합으로 만들어 내고 IIS 접속제한 없이 만들면 좋지 않겠니?

서버제품(Windows Server)이 아니면 IIS는 개발,테스트 용도로만 쓰세요~')
Talk.create!(created_at: '2026-10-10 13:57:00', updated_at: '2026-10-10 13:57:00', id: 5, user_id: 6, title: '프리랜서 1년차 후기', tag_list: '프리랜서', content: '
장점: 출퇴근 없음, 하고 싶은 일 골라서 할수 있음
단점: 수입이 들쭉날쭉, 영업도 내가 해야함

4대보험 없는것도 생각보다 크네요.
')
Talk.create!(created_at: '2026-10-11 11:26:00', updated_at: '2026-10-11 11:26:00', id: 6, user_id: 11, title: '30대 중반인데 프로그래머 시작할수 있을까요?', tag_list: '취업, 프로그래머', content: '
예전에 약간의 프로그래밍,HTML 수업은 들어서 기초는 있고요
그 후에는 다른일 하다가 이제 다시 시작해 보려고 합니다.
이제 시작해도 괜찮은것지 걱정입니다.
')
Talk.create!(created_at: '2026-10-12 10:02:00', updated_at: '2026-10-12 10:02:00', id: 7, user_id: 9, title: '어제 지나가다 울던 아이', tag_list: '우주', content: '길에서 어떤 아이가 다른 애들이랑 놀다가 우는것 같더라고요
엄마, 아빠가 달래고 있는데
무슨 일인가 하고 들어보니 친구들이 자기만 빼고 술래잡기를 했다네요

아이의 말 : "나 다음에 쟤네들이랑 앞으로 안 놀꺼야"
"다음에 보면 다 우주로 보내버릴꺼야~!!!"  <= ㅋㅋㅋㅋㅋ')
Talk.create!(created_at: '2026-10-13 09:38:00', updated_at: '2026-10-13 09:38:00', id: 8,  user_id: 29, title: '세계 TOP 5 최강국이였던 우리나라(조선)', tag_list: '역사, 조선, 강대국', content: '
사람들이 지금이 우리나라가 최고 국력이고 옛날 조선은 비리비리 한 나라로 알고 있는데 이는 사실과 다릅니다.
현재 우리나라는 군사, 경제력 따지면 대충 10위권 또는 밖이지요

하지만 조선시대 임진왜란 전을 보면 인구가 거의 2천만으로 이때 인구 2천만 넘는 나라는 전 세계에 손에 꼽았습니다.
지금도 인구가 중요하지만 이 떄는 다 고만고만한 기술에 인구가 국력의 바로미터 지요
일본도 전국시대가 막 끝난 시점이라 인구가 엄청 줄어서 조선보다 적었을것으로 예상됩니다.

① 중국 (명나라)

    1억~1억 5,000만 명

    당시 세계에서 가장 인구가 많은 나라

② 인도 (무굴 제국)

    1억~1억 4,000만 명

    북인도를 장악한 무굴 제국이 급성장하며 인구 증가

③ 신성 로마 제국 (독일+오스트리아 등 포함)

    2,000만~2,500만 명

    유럽에서 가장 인구가 많은 정치체였지만, 여러 국가들의 연합 형태

④ 프랑스 왕국

    1,500만~2,000만 명

    16세기 말에 유럽에서 가장 인구가 많은 단일 국가였을 가능성 큼

⑤ 오스만 제국 (터키, 중동, 발칸반도 포함)

    2,500만~3,000만 명

    당시 유럽, 중동, 북아프리카를 지배하는 대제국


전 세계 따져 봐도 이 정도 였는데,  이 중 신성로마제국은 사실 하나의 나라라고 보기 힘들지요
또한 프랑스 보다도 중앙집권 체제가 더 잘 잡혀 있었고요

그러니 따지고 보면 조선보다 확실히 쎈나라는 명나라, 무굴제국, 오스만제국 밖에 없었다고 볼 수 있습니다.
그 밑에서 조선=일본=프랑스 비슷한 국력이였습니다.

다만 그 후 임진왜란, 호란, 기근 등으로 이 때의 인구는 조선말에나 되어서 회복 되었다고 합니다.
')
Talk.create!(created_at: '2026-10-14 22:52:00', updated_at: '2026-10-14 22:52:00', id: 9, user_id: 30, title: '연말 송년회 일정 잡혔습니다', tag_list: '송년회, 술', content: '
이번주만 송년회 4번입니다.
간이 버틸수 있을지 모르겠네요. 다들 건강 챙기세요

회사 송년회, 팀 송년회, 고등학교 동창, 예전 회사 동료들까지 줄줄이네요.
술자리 전에 우유 한잔, 중간중간 물 많이 마시기, 다음날 아침 꿀물은 필수입니다.
그리고 송년회 다음날 배포 일정은 절대 잡지 마세요 ㅋㅋ
')
Talk.create!(created_at: '2026-10-15 21:28:00', updated_at: '2026-10-15 21:28:00', id: 10, user_id: 21, title: '가성비 가상서버 마련하세요', tag_list: '가상서버, vultr', content: '
최고의 가성비 가상서버 업체 Vultr를 쓴지도 어느새 2년이 넘어가네요
이렇게 좋은 서비스를 잘 이용하고 있긴 했지만
도쿄리전을 쓰는거라 약간의 아쉬움이 있었는데..
뭐 그렇다고 속도에는 전혀 문제는 느껴지지는 않았습니다

그러던 중 보니 서울리전이 생겼었네요, 작년 5월에 생겼는데 그걸 모르고 있었네요....
이번에 저도 서울리전 생생해서 서버이전 했네요
이제는 너무나 익숙한 서버이전 작업,  하루도 안 걸려서 완전히 마쳤습니다.
이제는 일본서버 왔다갔다 하는 시간도 필요없네요~ ㅋㅋㅎ
속도는 빨라진것 모르겠지만 빨라졌겠지요??

<a href="https://www.vultr.com/?ref=8793281-6G">나도 가상서버 만들러 vultr.com으로 가기</a>
여러분들도 지금 바로 가입해서 가상서버를 마련하세요')
Talk.create!(created_at: '2026-10-16 20:04:00', updated_at: '2026-10-16 20:04:00', id: 11, user_id: 22, title: '해장 국밥 맛집 추천받습니다', tag_list: '맛집, 해장', content: '
판교 근처 국밥집 추천해주세요.
오늘도 어제 마신 술이 아직 안깼습니다

순대국, 돼지국밥, 콩나물국밥 다 좋습니다.
회사 근처 자주 가던 곳이 문을 닫아서 점심마다 헤매고 있어요.
줄 너무 길지 않고 혼밥하기 괜찮은 곳이면 더 좋겠습니다.
')
Talk.create!(created_at: '2026-10-17 17:26:00', updated_at: '2026-10-17 17:26:00', id: 12, user_id: 22, title: '오타로 삽질하는것은 프로그래머 운명인가요?', tag_list: 'PHP, 삽질',
content: 'IS+PHP를 위해서 웹플랫폼 관리자를 설치하고
IIS인터넷 정보 서비스 관리자에서 경로설정후에 웹에서 localhost에 접속했지만 나타나는것은 애러~

무슨일인지 살펴보니 권한문제로 해당폴더에 IIS_USRS,IUSR에 권한이 있어야 한다고 한다.
그래서 권한을 주려고 하는데 그런 사용자가 없다고 한다.

이게 무슨일인가? 해서 계속 이것저것 해보았지만 그런 사용자가 없어서 되지가 않았다.
뭐 다른거 해야되나 해서 이것저것 다 해보아도 되는거는 없이 시간만 가고....

거의 포기 하려고 하는 순간!, 보이는 스펠링 차이
IIS_USERS,IUSER로 입력했던것이다.
있지도 않은 E가 왜 있어 보였는지.....  미칠 노릇이였다.
이렇게 어이없이 오타로 인해서 몇시간 삽질한 바보같은 나였다.

여러분도 오타, 오인식 조심하세요~~
')
Talk.create!(created_at: '2026-10-18 16:02:00', updated_at: '2026-10-18 16:02:00', id: 13, user_id: 25, title: '아이맥 SSD로 바꾸니 날라다니네요', tag_list: 'SSD, 하드디스크, 아이맥',
content: '전에 다니던 회사에서 받아온 좀 오래된 아이맥(2015 late)이 있었는데요
원래부터 빠른 느낌이 없고 답답했습니다. 그래서 시간이 지나 처분해야되나 고민하던 중
SSD로 교체하면 훨씬 빨라진다는 정보를 듣게되었습니다. SSD로 하면 빨라지겠지만 얼마나 빨라질까 약간 의심은 하면서
이번에 SSD로 교체해봤는데...
와~  컴퓨터가 새로 태어났네요?, SSD로 바꿨을뿐인데 이렇게 좋아질줄은 몰랐습니다.
역시 SSD가 짱이네요
')
Talk.create!(created_at: '2026-10-19 15:38:00', updated_at: '2026-10-19 15:38:00', id: 14, user_id: 24, title: '알리익스프레스로 주문해봤어요', tag_list: 'SSD, 하드디스크, 알리익스프레스, 호갱',
content: '이번에 가지고 있는 옛날 아이맥 하드디스크를 SSD로 교체하려고 아이맥 액정 조립 스티커를 사려고 찾아봤는데
우선 국내 인터넷 쇼핑몰들을 봤습니다. 스티커가 가격이 너무 비싸다고 생각되는 가격들이더군요.
그래서 최근에 설치한 알리익스프레스앱에서 가격을 찾아보니.....
헉~!!  제가 생각한 정상 가격이였습니다.  국내 쇼핑몰이 3만원이면 알리에서는 3천원 정도였습니다.
참....  아무리 차이가 난다 해도 이게 말이 되는건지?

국내 쇼핑몰 쓰는사람들은 호갱이였던것입니다.
우리 모두 호갱 되지 말고 알리익스프레스 설치하고 가격 확인해요~~
')
Talk.create!(created_at: '2026-10-20 14:14:00', updated_at: '2026-10-20 14:14:00', id: 15, user_id: 27, title: '한국형 개발 문화 바뀌었으면', tag_list: '개발문화', content: '
갑을병정 하청 구조 때문에 실제 개발하는 사람은 돈을 제일 적게 받죠.
언제쯤 바뀔까요

발주처에서 나온 금액이 중간 업체를 몇 번 거치면 실제 개발자한테는 절반도 안 내려옵니다.
일정은 줄고 요구사항은 늘고, 결국 야근으로 메우는게 반복되네요.
테스트, 문서화 같은건 사치가 되고 품질은 떨어지고요.
개발자를 비용이 아니라 투자로 보는 회사가 더 많아졌으면 좋겠습니다.
')
Talk.create!(created_at: '2026-10-21 13:50:00', updated_at: '2026-10-21 13:50:00', id: 16, user_id: 28, title: '첫 외주 작업 끝냈어요!', tag_list: '외주, 프리랜서', content: '
지인 병원 홈페이지 만들어줬는데 너무 좋아하시네요.
작지만 첫 수익이라 뿌듯합니다 ㅎㅎ
')
Talk.create!(created_at: '2026-10-22 11:19:00', updated_at: '2026-10-22 11:19:00', id: 17,  user_id: 28, title: 'N100프로세서 컴퓨터가 최고의 가성비', tag_list: '가성비, 추천, PC, 미니PC, N100', content: '
요즘도 N100프로세서 미니 PC들이 싸게 계속 나오네요, 최근에는 10만원대면 미니 PC에 16램에 윈도우 포함인것을 살 수가 있네요
미쳤어요~~, 이건 윈도우를 사니 미니 PC를 주는 거네요
저는 N100미니 피시 대신 N100노트북을 쓰는데요 정말 좋아요
N100프로세서는 유투브 4K영상도 완전 잘 재생된다는 사실, 게다가 전기도 최고 조금 사용하니 단점을 찾기가 힘드네요
게임 안 할거면 다들 N100프로세서 컴퓨터 사서 돈 아끼고 전기도 아끼세요
')
Talk.create!(created_at: '2026-10-23 10:55:00', updated_at: '2026-10-23 10:55:00', id: 18,  user_id: 32, title: '하하하, 개발자 도구 제한??', content: '
어느 청첩장 제작 사이트를 보고 있다가 개발자 도구로 봐볼라고 F12를 누르니 뜨는 경고창

"본 서비스는 민감함 개인정보를 보호하기 위해 개발자 도구 사용을 엄격히 제한 합니다.
개발자 도구 호출 시, 귀하의 정보가 로그로 기록되면 반복 시 서비스 이용이 제한될 수 있습니다."

ㅋㅋㅋ, 장난해?? F12 막혔구나 하면서 브라우저에서 메뉴로 개발자 도구 들어가니 당연히 그냥됨

하..............
예전부터 소스보기, 마우스 오른쪽 버튼 클릭, 복사-붙여넣기 막는 아무 소용없는 짓들, 마찬가지로 다 브라우저 메뉴에서 하면 됨
아무리 개발자 아니라도 개발자도구만 사용할줄 알아도 브라우저 메뉴에서 누르는 것은 다 할 줄 알텐데?
막히는 사람들이 있을거로 생각하고 만든거?? 웃으라고 만든거?? 짜증나라고 만든거??
')
Talk.create!(created_at: '2026-10-24 09:31:00', updated_at: '2026-10-24 09:31:00', id: 19, user_id: 20, title: '도커 안 쓰시는 분 계신가요', tag_list: '도커, 서버', content: '
개발환경 맞추는데 도커만한게 없네요.
다만 맥에서는 파일 동기화가 느려서 좀 답답합니다.
')
Talk.create!(created_at: '2026-10-25 22:45:00', updated_at: '2026-10-25 22:45:00', id: 20, user_id: 26, title: '외장하드 또 샀습니다', tag_list: '저장강박증, 하드디스크', content: '
8TB 짜리 샀는데 벌써 반 찼습니다.
뭘 저장했는지 저도 모르겠어요

열어보니 같은 프로젝트 백업이 날짜별로 수십개, 언젠가 볼거라고 받아둔 강의 영상,
10년전 사진 폴더 복사본의 복사본...
정리하려고 열었다가 "이거 나중에 필요할수도" 하고 그냥 닫았습니다.
아무래도 이번 주말에는 중복 파일 찾는 프로그램부터 돌려봐야겠어요.
')
Talk.create!(created_at: '2026-10-26 21:21:00', updated_at: '2026-10-26 21:21:00', id: 21, user_id: 23, title: '웹서버 mineType 미설정으로 삽질함', tag_list: '서버설정, 삽질',
content: '사용자가 비디오 파일을 업로드하고 그내용 볼수 있게 하는 게시판을 만들고 있었습니다.

  이미 이전에도 했던 내용이라 별 어러움 없이 처리 될줄 알았는데 안되는겁니다!!
<video width="넓이" height="높이" controls>
<source src="업로드한 mp4경로" type="video/mp4">
<source src="업로드한 ogg경로" type="video/ogg">
  Your browser does not support the video tag.
</video>

이런 내용이었는데 안될 이유가 없는데 안 되는겁니다. ㅜ.ㅜ
이리저리 왜 안되는가를 보니.........

웹서버 mineType에 등록이 안되어 있어서 그랬습니다.
이전 서버에는 등록이 되어있었는데 이 서버에는 등록이 안되어있던겁니다.
다시 생각하면 당연히 그런것을 생각못하고 프로그램이 잘못되었는가 하면서 또 삽질을 몇시간 했습니다.

mineType등록은 설정 파일에(보통 따로 mineTyp설정 파일이 있음)
AddType video/mpeg  .mp4
이런식으로 추가하고 적용시키면 됩니다.

결론 = Video태그 쓰려면 서버에 mineType등록 되어 있는 파일 형식이여야 된다.
')
Talk.create!(created_at: '2026-10-27 20:57:00', updated_at: '2026-10-27 20:57:00', id: 22, user_id: 7, title: '시놀로지 NAS 들였습니다', tag_list: 'NAS, 백업', content: '
사진, 소스 백업용으로 샀는데 도커도 돌아가서 개인 서버로 쓰기 좋네요.
백업은 3-2-1 규칙 지키세요. 3개 복사본, 2종류 매체, 1개는 외부
')
Talk.create!(created_at: '2026-10-28 17:19:00', updated_at: '2026-10-28 17:19:00', id: 23, user_id: 18, title: '개발자용 맥북 안내', content: '
요즘 보면 웹개발한다고 맥북 프로도 사고 맥스도 사고 하는데... 참........
웹개발 하는데 그런거 필요 없다고!!
M1에어면 안되는게 없는데 왜 돈 낭비들 하고 있는지, 그러고 보면 애플이 가격 정책을 잘하는것 같어
인간의 저런 호갱 본색을 제대로 저격하는듯
프로 필요한 사람은 동영상 제작 하는 사람이나 필요하고, 맥스는 정말 0.1%의 사람에게나 필요할까?
M1에어로 아이폰 빌드 하는대도 기존의 인텔맥의 1/5 시간 정도 밖에 안 걸리는 막강한 성능입니다.
')
Talk.create!(created_at: '2026-10-29 16:55:00', updated_at: '2026-10-29 16:55:00', id: 24, user_id: 8, title: '주식이 코인보다 좋은이유', tag_list: '주식,코인', content: '주식은 9시부터 3시반까지 잃는데
코인은 24시간 잃음
')
Talk.create!(created_at: '2026-10-30 15:31:00', updated_at: '2026-10-30 15:31:00', id: 25, user_id: 5, title: '금요일 배포는 하지 맙시다', tag_list: '배포, 금요일', content: '
금요일 오후 5시에 배포했다가 주말 내내 장애 대응했습니다.
배포는 화, 수 오전이 국룰입니다.
')
Talk.create!(created_at: '2026-10-31 14:07:00', updated_at: '2026-10-31 14:07:00', id: 26,  user_id: 31, title: '리엑트네이티브 Mac 없이 github action으로 빌드 성공~!', tag_list: 'git, github', content: '
AI 랑 같이 해서 뚝딱뚝딱 겨우 만들고는 있는데…..

그냥 혼자 했으면 시간을 얼마나 더 썼을지

그렇게 해서 만든 거 이제 올리려고 하는데 mac컴퓨터 팔아서 없어서
github action 으로 iOS빌드 하는데 인증서 막힐 때 마다 시간 하루를 쓰네요……… ㅜ.ㅜ

이전에 mac 에서 빌드 안 해봤거나 Azure에서 빌드 안 해봤으면 이것도 못했을듯?

웬만한 사람은 이전에 성질나서 그만둘 가능성 80~90%


  이거 왜 그냥 한번에 되는것 같은 거 없나?

드디어 이틀만에 빌드 성공

하여간 Mac 없이 빌드 한걸로 고생한거 위안 받았네요



그런데 이렇게 고생해서 해봤자, 계산해보니 인건비도 안 나오게 생겼네요

슬슬 전직 해야겠습니다.')
Talk.create!(created_at: '2026-11-01 13:43:00', updated_at: '2026-11-01 13:43:00', id: 27, user_id: 2, title: '국산 오픈소스 많아졌으면 좋겠네요', tag_list: '오픈소스', content: '
해외 오픈소스는 많이 쓰면서 기여는 잘 안하는것 같아요.
작은 버그리포트, 문서 번역부터라도 시작해봅시다.
')
Talk.create!(created_at: '2026-11-02 11:12:00', updated_at: '2026-11-02 11:12:00', id: 28, user_id: 20, title: '자동테스트를 써야 프로그래머입니다.', tag_list: '테스트, 자동, 셀레늄, 프로그래머', content: '
셀레늄 안 쓰고 일일히 클릭하여 테스트 하는 사람은 웹프로그래머 아니잖아요?
테스트 클릭 노가다꾼인가요?

폼 몇개만 되어도 변경때 마다 일일히 테스트 하려면 시간 다 잡어 먹잖아요?
테스트가 다 잘 된다는 보장도 없고요
사용자가 변경후 애러 찾아줘서 고치면 사용자로부터 신뢰가 다 없어진 다음이지요
프로그램은 애러 고친다고 해도 사용자로부터의 신뢰는 못 고치지요

저도 부끄럽게도 여지껏  위처럼 지냈고 사용자가 애러 다 찾아줬습니다.
이번에 셀레늄을 이용한 자동화 테스트를 만들어서 변경사항이 일어나도 프로그램 전체를 일일히 클릭하지 않고 테스트 할수 있게 하였습니다.
저는 이제 웹프로그래머 입니다.

아직 셀레늄 안 쓰시는 분들은 지금 바로 시작하세요
각 언어별로 플러그인 다 나와있으니,  각자 자신에게 가장 잘 맞는것으로 해서 시작하세요')


Market.create!(created_at: '2026-11-05 22:38:00', updated_at: '2026-11-05 22:38:00', id: 1, user_id: 22, title: '워드프레스사이트 제작', content: '
워드프레스를 이용한 사이트 제작을 하려고 합니다.
')

Market.create!(created_at: '2026-11-06 21:14:00', updated_at: '2026-11-06 21:14:00', id: 2, user_id: 23, title: 'PHP로 만들어진 사이트 1년 유지보수 작업', content: '
PHP로 만들어진 사이트 1년동안 유지보수 맡아주실분 구합니다.
시간은 한달 기준 1주(40시간) 작업량 생각하고 있습니다.
')

Market.create!(created_at: '2026-11-07 20:50:00', updated_at: '2026-11-07 20:50:00', id: 3, user_id: 24, title: 'Rails로 사이트 1년 유지보수 작업', content: '
Rails로 만들어진 사이트 1년동안 유지보수 맡아주실분 구합니다.
시간은 한달 기준 1주(40시간) 작업량 생각하고 있습니다.
')





Blog.create!(created_at: '2026-10-30 15:31:00', updated_at: '2026-10-30 15:31:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "10.jpg")) }, user_id: 10, program_language_id: 3, blog_category_id:1, title: '워드프레스를 위한 PHP 설치, 설정', content: '워드프레스 설치는 이렇게')
Blog.create!(created_at: '2026-10-31 14:07:00', updated_at: '2026-10-31 14:07:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "11.jpg")) }, user_id: 11, program_language_id: 3, blog_category_id:1, title: '워드프레스 설치,설정', content: '워드프레스')
Blog.create!(created_at: '2026-11-01 13:43:00', updated_at: '2026-11-01 13:43:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "12.jpg")) }, user_id: 12, program_language_id: 3, blog_category_id:1, title: '워드프레스 시작하기', content: '워드프레스 시작하기')
Blog.create!(created_at: '2026-11-02 11:12:00', updated_at: '2026-11-02 11:12:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "13.jpg")) }, user_id: 13, program_language_id: 3, blog_category_id:1, title: '워드프레스 리플리케이션 플러그인',
content: "
홈페이지가 Wordpress로 운영되고 있고
2대 이상의 DB서버가 있어서 부하분산을 하고싶다면 바로 이 플러그인을 사용하면 됩니다.
<a href='https://wordpress.org/plugins/hyperdb' target='_blank'>HyperDB</a>



물론 2대 이상의 DB서버는 MySQL Replication으로 복제가 되어 서로 언제나 같아야 겠지요
MySQL Replication에 대해서는 많은 자료가 있기에 따로 설명하지 않겠습니다.


HyperDB플러그인을 받게되면 2개의 파일이 있는데

db.php와 db-config.php입니다.
이름으로 금방 알수 있겠지만 설정파일과 실제적으로 작동하는 파일입니다.

홈페이지에서는 설명하기로는
db.php 파일을 wp-content폴더 밑에 가져다 놓는것으로 설치는 끝이라고 하네요(실제로 그렇습니다)
설정파일은 어디에 있던지 지정만 해주면 상관없지만

저는 wp-config.php와 같은 위치에 놓고
wp-config.php의

if ( !defined('ABSPATH') )
  define('ABSPATH', dirname(__FILE__) . '/');

밑부분에

define('DB_CONFIG_FILE', ABSPATH.'db-config.php');
로 추가해서 db-config.php파일을 찾을수 있게 했습니다.

db-config.php은 커넥션들을 설정해주는것인데

저의 설정은

$wpdb->add_database(array(
    'host'     => DB_HOST,     // If port is other than 3306, use host:port.
    'user'     => DB_USER,
    'password' => DB_PASSWORD,
    'name'     => DB_NAME,
    'write'    => 1,
    'read'     => 1,
    'dataset'  => 'global',
    'timeout'  => 0.2,
));

$wpdb->add_database(array(
    'host'     => DB_SLAVE_1,     // If port is other than 3306, use host:port.
    'user'     => 'wordpress_ro',
    'password' => 'wordpress_ro',
    'name'     => DB_NAME,
    'write'    => 0,
    'read'     => 1,
    'dataset'  => 'global',
    'timeout'  => 0.2,
));

이런식으로 되어 있습니다.
슬레이브에는 당연히 write는 0으로 해야겠지요?
저의 경우는 보다시피 계정도 Read Only권한을 가진 계정으로 접속하게 설정했습니다.
마스터의 경우는 읽기부하를 받게 할지 안할지는 선택적으로 처리하면 될듯합니다.
저의 경우는 2대밖에 없지만 많은 DB서버가 있다면  Replication과  HyperDb플러그인으로
Wordpress홈페이지의 DB부하 분산은 걱정은 끝!!~~")



Blog.create!(created_at: '2026-11-03 10:48:00', updated_at: '2026-11-03 10:48:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "14.jpg")) }, user_id: 14, program_language_id: 3, blog_category_id:1, title: '다국어 기능을 위한 gettext, 하지만 평소에도 쓰면 좋아요',
             content: "
PHP에서 gettext는 다국어를 위한 확장기능이며

PHP에서 gettext기능을 이용하기 위해서는 활성화 되어 있어야 되며 phpinfo()에서 gettext부분이 있어야 됩니다.
이부분에 없다면 php.ini 에서 extension=gettext.so(윈도우는 dll)부분에서 앞에 주석을 없애고 재시작 하세요
phpinfo()에서 이렇게 한줄만 나오면 gettext를 사용할 수 있는 환경인것입니다.

gettext기능은 원래 다국어 지원을 위해서 만들어진 기능으로 이렇게 모든 문자열을 한곳에서 처리하므로 각 언어에 맞게 수정한 파일들을 각 언어별 폴더에 넣어놓으면 모든 문자열이 각 언어로 바뀌게 됩니다.

보통 프로그램을 보면 사용자에게 보이는 문자열(메뉴, 버튼의 텍스트, 애러-성공 메세지)이 곳곳에 쓰이는데
gettext기능을 사용해서 다국어로 변환 할수 있고 통합적으로 관리 할 수 있습니다.

예를 들면 gettext기능을 쓰지 않고 메세지 수정할 일이 생겼다고 한다면 이 텍스트가 들어있는게 100개라면 100개가 있는곳을 찾아서 전부 수정해주어야 겠지요?...  헉 소리 납니다.
하지만 gettext기능을 이용한다면 po파일을 열어서 수정후 저장(mo파일) 하면 처리가 끝나게 됩니다.
그러므로 다국어를 쓰지 않을때도 저런 수정관련을 위해서 써주면 매우 좋은 기능입니다.

프로그램상에서는 gettext('문자열')로 쓰이게 되는데 gettext()대신에 짧게 _()로 사용하는게 일반적입니다.
즉 _() = gettext() 입니다. 'gettext'라고 매번 쓰는것보다 '_'가 훨씬 간단하고 좋지요?
_('문자열')로 사용하면 됩니다.

워드프레스나 다른 프레임워크에서는 __()등의 함수('_'가 두개임)를 쓰는데 저 함수는 해당프레임워크에서 제공해주는 함수로서 PHP기본 gettext와는 다릅니다.
물론 해당 프레임워크에서는 저것을 쓰는것이 더 편의성이 있고 맞는 방법이지만 다른것이라는 것만 인식하면 바뀌었을때 헷갈리는 일이 없겠지요?

gettext의 세부 사용방법은 여기를 참고하세요

http://php.net/manual/kr/book.gettext.php

또한 gettext는 직접 작성하기보다는 po에디터라는 전용 에디터를 사용하는데
www.poedit.net 로 받아서 사용하세요")


Blog.create!(created_at: '2026-11-04 09:24:00', updated_at: '2026-11-04 09:24:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "15.jpg")) }, user_id: 15, program_language_id: 3, blog_category_id:1, title: 'PHP Filter를 사용해서 깨끗한값만 받으세요',
             content: "

프로그램에서 사용자의 잘못된 입력값을 중간에서 잡어서 잘못된 입력값이 입력되지 않게하고
이를 사용자에게 잘 알려주는것은 프로그램의 기본입니다.


그러나.........
이런 기본도 못하는 프로그램이 많은것도 사실입니다.
또한 이를 처리하기 위해서 각자의 방법으로 처리를 하게되는데 이는 제대로 검증되지 못하였기에 언제나
불안요소를 안고 가게됩니다.

그래서 나온것이 PHP에서는 Filter입니다.
5.2버전 이전에는 PECL확장으로 존재했었고 5.2부터 기본에 포함되었으므로 기본에 포함된지 꽤 오래 되었는데
아직도 제대로 쓰는곳을 보기가 힘드네요
막강한 기능을 가진 Filter에 대해 일일히 설명하기는 힘들고
여기 http://php.net/manual/kr/book.filter.php를 보시면 쉽게 이해될것입니다.

이런 필터를 구현할 때 정규표현식으로 구현하는 경우가 많은데
이를 이용하면 힘들게 정규표현식 쓸 필요도 없이 간단하게 모든 데이터를 필터링할 수 있습니다.
Filter와 PDO bind를 쓰면 이상한 데이터가 들어가는걸 다 막을수 있습니다.

깨끗한 데이터만 입력되는 제대로된 PHP프로그램을 제작하려면 Filter를 꼭 사용해주세요~~
")




Blog.create!(created_at: '2026-11-05 22:38:00', updated_at: '2026-11-05 22:38:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "16.jpg")) }, user_id: 16, program_language_id: 3, blog_category_id:1, title: 'PHP에서 SQL-Server 데이터베이스 접속하기',
             content: "
PHP는 어느 데이터베이스라도 접속확장이 있으며 이를 이용해서 해당 데이터베이스에 접속하여 프로그램을 제작하면 됩니다.
PHP에서 SQL-Server 에 접속하여 사용하려면 역시 해당 드라이버가 필요한데 드라이버 이름은 sqlsrv 입니다.
sqlsrv는 SQL-Server의 제작 회사인 microsoft에서 제공하므로 문서와 지원이 좋습니다.
(5버전 때 제가 사용 할때만 해도 별로 자료가 없고 지원이 없었던걸 생각하면 지금은 너무나 좋습니다)

<a href='https://github.com/microsoft/msphpsql' target='_blank'>sqlsrv github 문서</a>
이 문서에 윈도우와 리눅스,MacOS에서 설치 방법이 다 있으며 윈도우가 아닌 경우가 많으니
<a href='https://learn.microsoft.com/ko-kr/sql/connect/php/installation-tutorial-linux-mac?view=sql-server-ver16' target='_blank'>리눅스,MacOS에서 설치</a>
에 있는대로만 따라하면 쉽게 설치 됩니다.
sqlsrv를 설치하고 재시작이 잘 된 이후에 phpinfo()에서 sqlsrv가 있으면 성공입니다.

윈도우의 주의할것은 경우 32비트, 64비트, ts인지 ,nts인지를 확인하여 맞는 dll을 쓰는것인데
ts는 Thread Safety의 약자로 phpinfo에서 확인 할수 있습니다.

이런 방법들을 통해 PHP로 SQL-Server에 접속하여 이용할수 있다.
MySQL로만 사용했다면 PHP로 다른 데이터 베이스를 접근해서 사용하는 재미도 쏠쏠하다.

특히 PDO로 접속하면 어떤 데이터 베이스던지 간에 똑같은 코딩스타일로 만들수 있는 매력이 있다.
PDO로 어떤 데이터베이스던지 상관 없이 만드는 재미를 느껴보세요~~
")




Blog.create!(created_at: '2026-11-06 21:14:00', updated_at: '2026-11-06 21:14:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "17.jpg")) }, user_id: 17, program_language_id: 3, blog_category_id:1, title: '젠투리눅스에서 커널컴파일 해보기',
             content: "
리눅스를 사용하는 또 하나의 재미인 커널 컴파일입니다.

커널 컴파일이란?
커널(Kernel)은 OS의 핵심으로 이를 바탕으로 여러 프로그램이 그 위에서 돌아가게 됩니다.
컴파일(Compile) 은 소스코드를 컴퓨터가 알아듣게 변환하는 과정으로 이를 통해서 실제 돌아가게 되는 코드가 만들어 집니다.


즉 커널컴파일이란 커널소스를 컴파일하여 커널을 생성하는 과정이라고 할 수 있습니다.
OS의 핵심을 직접 컴파일 한다니?  윈도우에서는 느낄수 없는 재미지요
그럼 어렵지 않냐고요?  물론 처음은 조금 어렵지만 몇번 하면 금세 익숙해질수 있습니다.
쉽게 생각하면 커널소스를 컴파일을 하는것 뿐입니다.
특히 젠투리눅스에서는 더 쉽습니다.

그럼 커널 컴파일은 왜 하나요?

리눅스 설치시 설치된 커널은 일반적인 모든 사양을 포함하게 되어있습니다.
이말은 모든 하드웨어에서도 잘 돌아가게 된다는 말이지만 그를 위해서 내 컴에는 있지도 않은 하드웨어
나에게는 필요없는 기능들도 다 포함되어 있어서 무겁다는 뜻이지요
커널 컴파일을 통해 나에게 필요없는 것들은 빼고 딱 맞는 커널을 만들어서 최고의 성능을 낼 수있습니다

그럼 한번 시작해볼까요?

우선 커널 소스를 설치
emerge gentoo-sources로 설치하면 쉽게 되지요
설치후엔 cd /usr/src 로 이동하여 linux폴더가 있는지 확인합니다
/usrc/src/linux 폴더가 최신소스이면 됩니다.


다음은 emerge genkernel로 소스컴파일 쉽게하는 도구 설치
genkernel 이 있으면 설정만 하면 컴파일은 그냥 자동으로 됩니다.
genkernel --menuconfig all로 실행후 설정하고 나오면 컴파일이 진행됩니다.

컴파일 완료후엔 /boot 디렉토리 가서 잘 완료되었는지 확인하고 Grub에 현재 버전으로 부팅되게 하면 됩니다.
")


Blog.create!(created_at: '2026-11-07 20:50:00', updated_at: '2026-11-07 20:50:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "18.jpg")) }, user_id: 18, program_language_id: 3, blog_category_id:1, title: '오라클 클라우드에서 루비설치',
content: '
이번에 오라클 클라우드를 사용해보면서 rbenv install 3.2.2 로 루비를 설치하는데
덕분에 우분투 apt만 쓰다가 yum을 오랬만에 쓰게 되었네요

ruby에 필요한 yaml패키지를 설치하는데 yaml-devel가 없는겁니다?
엥? 뭐지 그냥 yaml패키지만 설치하면 되나 하면서 진행하는데 역시나 "yaml.h not found" 나오면서 문제가 생기네요.
  뭐야 이건??  없는 yaml-devel패키지를 어떻게 설치하라는거야?? -.-;;
여기 저기 검색해보다 알아보니

dnf config-manager --set-enabled ol8_codeready_builder
이런거를 해줘야 되었었네요

이렇게 하고나니 yaml-devel패키지가 있고 설처되었으며 그후에 진행하니 rbenv install을 통해서 ruby를 설치할수 있게 되었습니다.')


########################################################################
# 추가 글 (기존 글 이후로 날짜가 이어짐)
########################################################################

# ---------------------------------------------------------------- 공지
Notice.create!(created_at: '2026-11-28 21:00:00', updated_at: '2026-11-28 21:00:00', title: '회원 프로필 사진 기능 추가', content: '회원 정보 수정에서 프로필 사진을 올릴수 있게 되었습니다.
글 목록, 댓글에 프로필 사진이 같이 표시됩니다.')
Notice.create!(created_at: '2026-11-29 20:36:00', updated_at: '2026-11-29 20:36:00', title: '질문/답변 게시판 개편 안내', content: '질문/답변 게시판에 언어별, 분류별 필터가 추가되었습니다.
질문 올리실때 언어와 분류를 꼭 선택해주세요. 답변 받기가 훨씬 쉬워집니다.')
Notice.create!(created_at: '2026-11-30 17:58:00', updated_at: '2026-11-30 17:58:00', title: '소셜 로그인 지원', content: '카카오, 네이버, 구글, 깃허브 계정으로 로그인 할수 있습니다.
기존 회원분들은 회원정보에서 계정 연결을 하시면 됩니다.')
Notice.create!(created_at: '2026-12-01 16:34:00', updated_at: '2026-12-01 16:34:00', title: '서버 점검 안내', content: '서버 이전 작업으로 새벽 2시부터 4시까지 접속이 원활하지 않을수 있습니다.
양해 부탁드립니다.')
Notice.create!(created_at: '2026-12-02 15:10:00', updated_at: '2026-12-02 15:10:00', title: '서버 이전 완료', content: '서버 이전이 끝났습니다. 페이지 속도가 체감될 정도로 빨라졌어요.
혹시 이상한 부분 발견하시면 문의 게시판에 남겨주세요.')
Notice.create!(created_at: '2026-12-03 14:46:00', updated_at: '2026-12-03 14:46:00', title: '태그 기능 추가', content: '블로그, 자유게시판 글에 태그를 달수 있습니다.
태그를 클릭하면 같은 태그가 달린 글을 모아서 볼수 있어요.')
Notice.create!(created_at: '2026-12-04 13:22:00', updated_at: '2026-12-04 13:22:00', title: '외주 마켓 게시판 오픈', content: '외주 작업을 구하거나 맡길수 있는 마켓 게시판을 열었습니다.
사기 피해 예방을 위해 계약서는 꼭 작성하시고, 선금은 신중하게 결정하세요.')
Notice.create!(created_at: '2026-12-05 11:51:00', updated_at: '2026-12-05 11:51:00', title: '게시판 이용 규칙 안내', content: '욕설, 비방, 광고성 글은 예고 없이 삭제됩니다.
질문 글은 해결된 후에도 지우지 말아주세요. 다른 분들께 도움이 됩니다.')
Notice.create!(created_at: '2026-12-06 10:27:00', updated_at: '2026-12-06 10:27:00', title: '다크모드 지원', content: '시스템 설정에 맞춰 다크모드가 자동으로 적용됩니다.
야간 코딩하시는 분들 눈 건강 챙기세요.')
Notice.create!(created_at: '2026-12-07 09:03:00', updated_at: '2026-12-07 09:03:00', title: '연말 휴무 안내', content: '연말에는 운영진 응답이 늦어질수 있습니다.
한 해 동안 참여해주신 모든 분들 감사드립니다. 내년에도 잘 부탁드려요~')

# ---------------------------------------------------------------- 블로그
Blog.create!(created_at: '2026-11-08 17:12:00', updated_at: '2026-11-08 17:12:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "19.jpg")) }, user_id: 19, program_language_id: 2, blog_category_id:2, title: 'rails generate scaffold로 게시판 만들기', content: '
레일즈의 가장 큰 장점은 scaffold 입니다.
명령어 하나로 모델, 컨트롤러, 뷰, 마이그레이션, 라우팅까지 한번에 생성됩니다.

<code>rails generate scaffold Article title:string content:text</code>
<code>rails db:migrate</code>

이렇게 실행하고 /articles 로 접속해보면 목록, 등록, 수정, 삭제가 다 되는 게시판이 완성되어 있습니다.
처음엔 scaffold로 만들고 필요없는 부분을 지워가면서 공부하는게 제일 빠릅니다.
')
Blog.create!(created_at: '2026-11-09 16:48:00', updated_at: '2026-11-09 16:48:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "20.jpg")) }, user_id: 20, program_language_id: 2, blog_category_id:2, title: '레일즈 라우팅 resources 이해하기', content: '
config/routes.rb 에 resources :articles 한줄이면 7개의 기본 라우팅이 만들어집니다.

index, show, new, create, edit, update, destroy

<code>rails routes</code> 명령어로 어떤 주소가 어떤 액션에 연결되는지 확인할수 있습니다.
필요한 액션만 쓰고 싶으면 only 옵션을 사용하세요.

<code>resources :articles, only: [:index, :show]</code>
')
Blog.create!(created_at: '2026-11-10 15:24:00', updated_at: '2026-11-10 15:24:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "21.jpg")) }, user_id: 21, program_language_id: 2, blog_category_id:2, title: 'ActiveRecord 연관관계 has_many, belongs_to', content: '
게시글과 댓글처럼 1:N 관계는 has_many, belongs_to로 표현합니다.

<code>class Article < ApplicationRecord
  has_many :comments, dependent: :destroy
end

class Comment < ApplicationRecord
  belongs_to :article
end</code>

이렇게 하면 article.comments 로 댓글들을 바로 가져올수 있습니다.
dependent: :destroy 를 넣어주면 게시글 삭제시 댓글도 같이 삭제됩니다.
')
Blog.create!(created_at: '2026-11-11 14:00:00', updated_at: '2026-11-11 14:00:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "22.jpg")) }, user_id: 22, program_language_id: 2, blog_category_id:2, title: 'N+1 쿼리 문제와 includes', content: '
목록에서 글쓴이 이름을 출력하면 글 갯수만큼 users 테이블 쿼리가 실행됩니다. 이게 N+1 문제입니다.

<code>@articles = Article.includes(:user).order(id: :desc)</code>

includes를 쓰면 쿼리 2번으로 끝납니다.
bullet 이라는 gem을 개발환경에 설치하면 N+1 발생시 알려주니 꼭 써보세요.
')
Blog.create!(created_at: '2026-11-12 13:36:00', updated_at: '2026-11-12 13:36:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "23.jpg")) }, user_id: 23, program_language_id: 2, blog_category_id:2, title: 'devise로 회원가입, 로그인 구현', content: '
회원 기능은 직접 만들지 말고 devise를 쓰세요.

<code>bundle add devise
rails generate devise:install
rails generate devise User
rails db:migrate</code>

컨트롤러에 before_action :authenticate_user! 를 넣으면 로그인한 사용자만 접근할수 있습니다.
뷰 수정이 필요하면 rails generate devise:views 로 뷰 파일을 꺼내서 고치면 됩니다.
')
Blog.create!(created_at: '2026-11-13 11:05:00', updated_at: '2026-11-13 11:05:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "24.jpg")) }, user_id: 24, program_language_id: 2, blog_category_id:2, title: 'Active Storage로 파일 업로드', content: '
레일즈 5.2부터 Active Storage가 기본으로 들어있습니다.

<code>rails active_storage:install
rails db:migrate</code>

모델에 has_one_attached :photo 를 추가하고 폼에 file_field만 넣으면 업로드가 끝납니다.
이미지 리사이즈는 image_processing gem과 variant를 사용하세요.
')
Blog.create!(created_at: '2026-11-14 10:41:00', updated_at: '2026-11-14 10:41:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "25.jpg")) }, user_id: 25, program_language_id: 2, blog_category_id:2, title: 'Action Text로 에디터 붙이기', content: '
게시판에 에디터가 필요하면 Action Text를 쓰면 됩니다.

<code>rails action_text:install</code>

모델에 has_rich_text :content, 폼에서 rich_text_area :content 로 바꾸면 Trix 에디터가 나타납니다.
이미지 드래그앤드롭 업로드도 기본으로 됩니다.
')
Blog.create!(created_at: '2026-11-15 09:17:00', updated_at: '2026-11-15 09:17:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "26.jpg")) }, user_id: 26, program_language_id: 2, blog_category_id:2, title: 'Turbo와 Stimulus 기초', content: '
레일즈 7부터 Hotwire(Turbo + Stimulus)가 기본입니다.
자바스크립트 거의 없이 SPA처럼 동작하는 페이지를 만들수 있어요.

Turbo Drive: 링크 클릭시 페이지 전체가 아닌 body만 교체
Turbo Frame: 페이지 일부만 교체
Turbo Stream: 서버에서 HTML 조각을 보내서 갱신

간단한 동작은 Stimulus 컨트롤러로 처리하면 됩니다.
')
Blog.create!(created_at: '2026-11-16 22:31:00', updated_at: '2026-11-16 22:31:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "27.jpg")) }, user_id: 27, program_language_id: 2, blog_category_id:2, title: 'kaminari로 페이지네이션', content: '
목록 페이지 나누기는 kaminari gem이 제일 편합니다.

<code>@articles = Article.order(id: :desc).page(params[:page]).per(20)</code>

뷰에서는 <code><%= paginate @articles %></code> 한줄이면 끝.
부트스트랩 테마도 rails g kaminari:views bootstrap4 로 바로 적용됩니다.
')
Blog.create!(created_at: '2026-11-17 21:07:00', updated_at: '2026-11-17 21:07:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "28.jpg")) }, user_id: 28, program_language_id: 2, blog_category_id:2, title: 'I18n으로 한글화 하기', content: '
config/application.rb 에 기본 언어를 설정합니다.

<code>config.i18n.default_locale = :ko</code>

rails-i18n gem을 설치하면 날짜, 에러메시지 등 기본 번역이 들어옵니다.
모델명, 속성명은 config/locales/ko.yml 에 activerecord 항목으로 추가하세요.
')
Blog.create!(created_at: '2026-11-18 20:43:00', updated_at: '2026-11-18 20:43:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "29.jpg")) }, user_id: 29, program_language_id: 2, blog_category_id:3, title: '레일즈 기본 테스트 Minitest', content: '
레일즈는 기본으로 Minitest가 들어있습니다.
scaffold로 만들면 테스트 파일도 같이 생성되니까 일단 돌려보세요.

<code>rails test</code>

모델 테스트, 컨트롤러 테스트부터 작성하는 습관을 들이면
나중에 리팩토링할때 무서울게 없습니다.
')
Blog.create!(created_at: '2026-11-19 17:05:00', updated_at: '2026-11-19 17:05:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "30.jpg")) }, user_id: 30, program_language_id: 2, blog_category_id:3, title: 'RSpec 설치와 기본 사용법', content: '
Minitest 대신 RSpec을 선호하는 분들도 많습니다.

<code>bundle add rspec-rails --group "development, test"
rails generate rspec:install</code>

describe, context, it 으로 문장처럼 테스트를 작성할수 있어 읽기가 좋습니다.
factory_bot 과 같이 쓰면 테스트 데이터 만들기도 편해요.
')
Blog.create!(created_at: '2026-11-20 16:41:00', updated_at: '2026-11-20 16:41:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "31.jpg")) }, user_id: 31, program_language_id: 2, blog_category_id:3, title: '시스템 테스트로 브라우저 자동화', content: '
rails test:system 은 실제 브라우저(크롬)를 띄워서 클릭, 입력을 자동으로 해줍니다.

<code>visit articles_url
click_on "새 글"
fill_in "제목", with: "테스트"
click_on "저장"
assert_text "저장되었습니다"</code>

헤드리스 크롬으로 돌리면 CI에서도 문제없이 실행됩니다.
')
Blog.create!(created_at: '2026-11-21 15:17:00', updated_at: '2026-11-21 15:17:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "32.jpg")) }, user_id: 32, program_language_id: 2, blog_category_id:3, title: 'GitHub Actions로 테스트 자동 실행', content: '
푸시할때마다 테스트가 자동으로 돌도록 GitHub Actions를 설정해 봅시다.
레일즈 7.1 부터는 rails new 할때 .github/workflows/ci.yml 이 같이 만들어집니다.

테스트가 실패하면 PR에 빨간불이 들어오니 실수로 깨진 코드를 머지할 일이 없어요.
')
Blog.create!(created_at: '2026-11-22 14:53:00', updated_at: '2026-11-22 14:53:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "33.jpg")) }, user_id: 33, program_language_id: 2, blog_category_id:4, title: 'nginx + puma 설정', content: '
실서버에서는 puma 앞에 nginx를 두고 리버스 프록시로 연결합니다.

<code>upstream app {
  server unix:///var/www/app/shared/tmp/sockets/puma.sock;
}
server {
  listen 80;
  root /var/www/app/current/public;
  try_files $uri @app;
  location @app { proxy_pass http://app; }
}</code>

정적 파일은 nginx가 직접 처리하므로 훨씬 빠릅니다.
')
Blog.create!(created_at: '2026-11-23 13:29:00', updated_at: '2026-11-23 13:29:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "34.jpg")) }, user_id: 34, program_language_id: 2, blog_category_id:4, title: 'Let\'s Encrypt로 무료 SSL 적용', content: '
요즘은 https 아니면 브라우저가 경고를 띄웁니다.
certbot 으로 무료 인증서를 발급받으세요.

<code>certbot --nginx -d example.com</code>

nginx 설정까지 자동으로 바꿔주고, 갱신도 크론으로 자동 등록됩니다.
')
Blog.create!(created_at: '2026-11-24 11:58:00', updated_at: '2026-11-24 11:58:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "35.jpg")) }, user_id: 35, program_language_id: 2, blog_category_id:4, title: 'Kamal로 도커 배포하기', content: '
레일즈 8부터 Kamal이 기본 배포 도구가 되었습니다.
config/deploy.yml 에 서버 IP와 이미지 이름만 적으면 됩니다.

<code>kamal setup
kamal deploy</code>

capistrano보다 설정이 간단하고, 무중단 배포도 기본으로 지원합니다.
')
Blog.create!(created_at: '2026-11-25 10:34:00', updated_at: '2026-11-25 10:34:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "36.jpg")) }, user_id: 36, program_language_id: 2, blog_category_id:4, title: '로그 관리 logrotate 설정', content: '
production.log 가 몇기가씩 쌓여서 디스크가 꽉 찬 경험 다들 있으시죠?
/etc/logrotate.d/ 에 설정을 추가해서 매일 압축, 2주 보관하도록 하세요.

<code>/var/www/app/shared/log/*.log {
  daily
  rotate 14
  compress
  copytruncate
}</code>
')
Blog.create!(created_at: '2026-11-26 09:10:00', updated_at: '2026-11-26 09:10:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "37.jpg")) }, user_id: 37, program_language_id: 3, blog_category_id:1, title: 'Composer 설치와 사용법', content: '
PHP의 bundler는 composer 입니다.

<code>composer require monolog/monolog</code>

composer.json 에 의존성이 기록되고 vendor 폴더에 설치됩니다.
require \'vendor/autoload.php\'; 한줄이면 모든 패키지를 자동으로 불러옵니다.
')
Blog.create!(created_at: '2026-11-27 22:24:00', updated_at: '2026-11-27 22:24:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "38.jpg")) }, user_id: 38, program_language_id: 3, blog_category_id:2, title: '라라벨 설치하고 첫 페이지 만들기', content: '
<code>composer create-project laravel/laravel blog
cd blog
php artisan serve</code>

routes/web.php 에 라우트를 추가하고 resources/views 에 blade 템플릿을 만들면 됩니다.
레일즈를 해보신 분이라면 구조가 많이 비슷해서 금방 적응합니다.
')
Blog.create!(created_at: '2026-11-28 21:00:00', updated_at: '2026-11-28 21:00:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "39.jpg")) }, user_id: 39, program_language_id: 3, blog_category_id:2, title: 'PDO로 안전하게 DB 다루기', content: '
mysql_query 같은 옛날 함수는 이제 그만 쓰세요.
PDO와 prepared statement를 쓰면 SQL 인젝션을 막을수 있습니다.

<code>$stmt = $pdo->prepare("SELECT * FROM users WHERE email = ?");
$stmt->execute([$email]);
$user = $stmt->fetch();</code>
')
Blog.create!(created_at: '2026-11-29 20:36:00', updated_at: '2026-11-29 20:36:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "40.jpg")) }, user_id: 40, program_language_id: 3, blog_category_id:3, title: 'PHPUnit으로 테스트 작성하기', content: '
<code>composer require --dev phpunit/phpunit</code>

tests 폴더에 클래스이름Test.php 파일을 만들고 test로 시작하는 메소드를 작성합니다.
<code>./vendor/bin/phpunit tests</code>
로 실행하면 됩니다. PHP도 테스트 작성하는 시대입니다.
')
Blog.create!(created_at: '2026-11-30 17:58:00', updated_at: '2026-11-30 17:58:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "41.jpg")) }, user_id: 1, program_language_id: 4, blog_category_id:2, title: 'fetch API로 AJAX 요청하기', content: '
이제 jQuery의 $.ajax 없이도 fetch로 충분합니다.

<code>const res = await fetch("/api/articles");
const data = await res.json();</code>

POST 요청시에는 레일즈의 CSRF 토큰을 헤더에 넣어주는것 잊지 마세요.
')
Blog.create!(created_at: '2026-12-01 16:34:00', updated_at: '2026-12-01 16:34:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "42.jpg")) }, user_id: 2, program_language_id: 4, blog_category_id:2, title: 'jQuery 없이 바닐라JS로 바꾸기', content: '
$(".btn") → document.querySelectorAll(".btn")
$(el).on("click") → el.addEventListener("click")
$(el).addClass() → el.classList.add()

요즘 브라우저는 기본 기능이 충분해서 jQuery를 걷어내도 크게 불편하지 않습니다.
')
Blog.create!(created_at: '2026-12-02 15:10:00', updated_at: '2026-12-02 15:10:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "43.jpg")) }, user_id: 3, program_language_id: 4, blog_category_id:1, title: 'importmap으로 node 없이 JS 관리', content: '
레일즈 7부터 importmap 이 기본입니다. node, webpack 없이 JS 라이브러리를 쓸수 있어요.

<code>bin/importmap pin sortablejs</code>

빌드 과정이 없으니 배포도 빨라지고 설정할것도 없습니다.
')
Blog.create!(created_at: '2026-12-03 14:46:00', updated_at: '2026-12-03 14:46:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "44.jpg")) }, user_id: 4, program_language_id: 5, blog_category_id:1, title: 'pyenv와 venv로 파이썬 환경 만들기', content: '
루비의 rbenv처럼 파이썬은 pyenv가 있습니다.

<code>pyenv install 3.12
pyenv local 3.12
python -m venv .venv
source .venv/bin/activate</code>

프로젝트마다 가상환경을 따로 만들어야 패키지 버전 충돌이 안 생깁니다.
')
Blog.create!(created_at: '2026-12-04 13:22:00', updated_at: '2026-12-04 13:22:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "45.jpg")) }, user_id: 5, program_language_id: 5, blog_category_id:2, title: 'Django와 Rails 비교', content: '
둘다 풀스택 프레임워크로 구조는 비슷합니다.

Django: admin 페이지가 기본 제공되는게 엄청난 장점
Rails: generator, 관례(Convention)가 강력해서 개발속도가 빠름

데이터 분석, AI랑 엮어야 하면 Django, 빠르게 서비스 만들거면 Rails 추천합니다.
')
Blog.create!(created_at: '2026-12-05 11:51:00', updated_at: '2026-12-05 11:51:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "46.jpg")) }, user_id: 6, program_language_id: 7, blog_category_id:2, title: 'CSS Flexbox 정리', content: '
가로 정렬 고민은 flexbox로 끝냅니다.

<code>.container {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 1rem;
}</code>

세로 가운데 정렬 때문에 고생하던 시절은 이제 끝났습니다.
')
Blog.create!(created_at: '2026-12-06 10:27:00', updated_at: '2026-12-06 10:27:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "47.jpg")) }, user_id: 7, program_language_id: 7, blog_category_id:2, title: 'CSS Grid로 레이아웃 잡기', content: '
2차원 레이아웃은 grid가 편합니다.

<code>.gallery {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
  gap: 16px;
}</code>

미디어쿼리 없이도 화면 크기에 맞춰 칸 수가 자동으로 바뀝니다.
')
Blog.create!(created_at: '2026-12-07 09:03:00', updated_at: '2026-12-07 09:03:00', blog_picture_attributes: { picture: File.open(Rails.root.join("public", "images", "blogs", "48.jpg")) }, user_id: 8, program_language_id: 1, blog_category_id:1, title: 'VS Code 개발 환경 추천 설정', content: '
추천 확장 프로그램

Ruby LSP - 루비 자동완성, 정의로 이동
ERB Formatter - erb 파일 정리
GitLens - 코드 줄마다 커밋 이력 표시
EditorConfig - 팀원과 들여쓰기 통일

formatOnSave 켜두면 코드 정리 신경 안 써도 됩니다.
')

# ---------------------------------------------------------------- 질문/답변
Question.create!(created_at: '2026-11-08 17:12:00', updated_at: '2026-11-08 17:12:00', id: 13, program_language_id: 2, question_category_id: 1, user_id: 13, title: 'puma 재시작 하면 502 Bad Gateway', content: '
배포할때마다 몇초간 502 가 뜹니다.
nginx + puma 로 운영중이고 capistrano 로 배포하면 마지막에 puma restart 가 실행되는데
그 사이에 접속한 사용자들은 nginx 502 Bad Gateway 화면을 보게 됩니다.
사용자가 많지는 않은데 그래도 배포할때마다 에러 화면이 나오니 신경쓰이네요.
배포중에도 끊기지 않게 하는 방법이 있을까요?
')
Answer.create!(created_at: '2026-11-09 23:37:00', updated_at: '2026-11-09 23:37:00', user_id: 36, question_id: 13, content: 'puma 를 restart 대신 phased-restart 로 하시면 무중단으로 재시작됩니다. 워커가 2개 이상이어야 합니다.')
Question.create!(created_at: '2026-11-09 16:48:00', updated_at: '2026-11-09 16:48:00', id: 14, program_language_id: 1, question_category_id: 6, user_id: 15, title: '신입 포트폴리오 어떻게 준비하나요', content: '
국비학원 수료하고 취업 준비중입니다. 포트폴리오는 어떤걸 만들어야 할까요?
학원에서 팀 프로젝트로 쇼핑몰을 만들긴 했는데 다들 비슷한걸 만들어서 차별점이 없는것 같아요.
혼자 프로젝트를 하나 더 만들어보려고 하는데 어떤 주제가 좋을지,
면접관 분들은 포트폴리오에서 어떤 부분을 많이 보시는지 궁금합니다.
')
Answer.create!(created_at: '2026-11-11 01:34:00', updated_at: '2026-11-11 01:34:00', user_id: 38, question_id: 14, content: '게시판 말고 본인이 실제로 쓰는 서비스를 하나 만들어서 배포까지 해보세요.
실서버 운영 경험, 테스트 코드, README 정리 이 세가지만 잘 되어있어도 눈에 띕니다.')
Answer.create!(created_at: '2026-11-11 06:02:00', updated_at: '2026-11-11 06:02:00', user_id: 39, question_id: 14, content: '면접관 입장에서 깃허브 커밋 이력 꾸준한 분이 좋아보이더라고요.')
Question.create!(created_at: '2026-11-10 15:24:00', updated_at: '2026-11-10 15:24:00', id: 15, program_language_id: 3, question_category_id: 2, user_id: 37, title: '라라벨 artisan migrate 접속 거부', content: '
php artisan migrate 하면 SQLSTATE[HY000] [2002] Connection refused 가 나옵니다.')
Answer.create!(created_at: '2026-11-11 14:00:00', updated_at: '2026-11-11 14:00:00', user_id: 19, question_id: 15, content: '.env 의 DB_HOST 를 확인하세요. 도커 쓰시면 localhost가 아니라 컨테이너 이름(mysql 등)으로 적어야 합니다.')
Question.create!(created_at: '2026-11-11 14:00:00', updated_at: '2026-11-11 14:00:00', id: 16, program_language_id: 4, question_category_id: 4, user_id: 39, title: 'fetch 로 POST 하면 422 에러', content: '
레일즈 서버로 fetch POST 요청하면 422 Unprocessable Entity 가 나옵니다.')
Answer.create!(created_at: '2026-11-12 17:04:00', updated_at: '2026-11-12 17:04:00', user_id: 21, question_id: 16, content: 'CSRF 토큰이 없어서 그렇습니다.
<code>headers: { "X-CSRF-Token": document.querySelector("meta[name=csrf-token]").content }</code>
헤더에 추가하세요.')
Question.create!(created_at: '2026-11-12 13:36:00', updated_at: '2026-11-12 13:36:00', id: 17, program_language_id: 2, question_category_id: 3, user_id: 10, title: 'redirect_to 후에 코드가 계속 실행돼요', content: '
redirect_to 했는데 아래 코드가 실행되면서 DoubleRenderError 가 납니다.')
Answer.create!(created_at: '2026-11-13 16:40:00', updated_at: '2026-11-13 16:40:00', user_id: 33, question_id: 17, content: 'redirect_to 는 함수를 끝내지 않습니다. redirect_to root_path and return 이렇게 return 을 붙여주세요.')
Question.create!(created_at: '2026-11-13 11:05:00', updated_at: '2026-11-13 11:05:00', id: 18, program_language_id: 1, question_category_id: 3, user_id: 20, title: 'PHP 서버 실행하려면 어떻게 해야되나요?', content: '
PHP개발을 하려고 서버를 돌려야 되는데 어떻게 해야될까요?
PHP 는 설치했고 php -v 하면 버전은 잘 나옵니다.
검색해보면 아파치 설치해라, XAMPP 설치해라 하는데 설정할게 많아서 헷갈리네요.
일단 내 컴퓨터에서 개발하면서 확인만 하면 되는데 간단한 방법이 있을까요?
')
Answer.create!(created_at: '2026-11-14 16:30:00', updated_at: '2026-11-14 16:30:00',  user_id: 1, question_id: 18, content: '
개발시 PHP서버 설정없이 서버 실행하는 법은 간단해요
개발시에는 굳이 웹서버 돌릴 필요없고요

터미널에서
"php -S 아이피:포트번호" 입력하면 됩니다.
')
Question.create!(created_at: '2026-11-14 10:41:00', updated_at: '2026-11-14 10:41:00', id: 19, program_language_id: 2, question_category_id: 5, user_id: 32, title: 'where 조건에 OR 쓰는 방법', content: '
제목이나 내용에 검색어가 들어간 글을 찾고 싶은데 OR 조건은 어떻게 쓰나요?
<code>Article.where("title LIKE ?", "%#{q}%").where("content LIKE ?", "%#{q}%")</code>
이렇게 하니까 AND 로 묶여서 제목이랑 내용 둘다 들어간 글만 나옵니다.
액티브레코드로 OR 조건 거는 방법 알려주세요.
')
Answer.create!(created_at: '2026-11-15 19:20:00', updated_at: '2026-11-15 19:20:00', user_id: 14, question_id: 19, content: '<code>Article.where("title LIKE ?", "%#{q}%").or(Article.where("content LIKE ?", "%#{q}%"))</code>
또는 문자열로 where("title LIKE :q OR content LIKE :q", q: "%#{q}%") 도 됩니다.')
Question.create!(created_at: '2026-11-15 09:17:00', updated_at: '2026-11-15 09:17:00', id: 20, program_language_id: 2, question_category_id: 3, user_id: 16, title: 'GET으로 되어있는 삭제링크 처리', content: '
게시판 페이지 작성 중, 글을 삭제할떄에
location.href="delete_ok.php?no="+<?=$list_row[\'no\']?>;
이런식으로 delete문이 있는 페이지에 get형식으로 값을 전달해서 삭제처리를 하게끔 해놓았는데요,,
아무리 봐도 저렇게 두면은 너무 위험할거같은데, 어떻게 수정 또는 변경을 해야할까요?
')
Answer.create!(created_at: '2026-11-16 11:14:00', updated_at: '2026-11-16 11:14:00', user_id: 36, question_id: 20, content: '
아주 않좋고 위험한것 맞습니다.
원칙적으로 삭제,입력은 POST로만 되게 해야됩니다.
그래야 좋은 품질이고요

jquery $.post만을 써도 되지만 이런 경우 javascript작동 안할 시 작동 안하므로

그것보다는 form을 만들고(method="post")  form.submit 이벤트에서 가로채서 이 때 $.post로 보내고 return false해주면
javascript가 되던 안되던 완벽히 작동하는 좋은 품질을 만들 수 있습니다.  <= 이것을 한번에 다 해주는 jquery plugin도 있습니다

http://jquery.malsup.com/form/
')
Question.create!(created_at: '2026-11-16 22:31:00', updated_at: '2026-11-16 22:31:00', id: 21, program_language_id: 3, question_category_id: 3, user_id: 36, title: 'session_start 헤더 에러', content: '
Warning: session_start(): Cannot send session cookie - headers already sent 가 납니다.')
Answer.create!(created_at: '2026-11-17 21:00:00', updated_at: '2026-11-17 21:00:00', user_id: 18, question_id: 21, content: 'session_start() 전에 echo 나 공백 출력이 있으면 그렇습니다.
파일 맨 앞 <?php 앞에 공백이나 BOM 이 있는지 확인하세요. 에디터에서 UTF-8(BOM 없음)으로 저장하면 됩니다.')
Question.create!(created_at: '2026-11-17 21:07:00', updated_at: '2026-11-17 21:07:00', id: 22, program_language_id: 1, question_category_id: 1, user_id: 7, title: '도메인 연결했는데 접속이 안돼요', content: '
가비아에서 도메인 사서 A 레코드에 서버 IP 넣었는데 접속이 안됩니다.
IP 주소로 직접 접속하면 사이트가 잘 나오는데 도메인으로 들어가면 "사이트에 연결할 수 없음" 이라고 나와요.
설정한지는 한 30분 정도 지났습니다.
서버는 클라우드 가상서버에 nginx 로 띄워놨어요. 뭘 더 해야 하나요?
')
Answer.create!(created_at: '2026-11-18 19:36:00', updated_at: '2026-11-18 19:36:00', user_id: 30, question_id: 22, content: 'DNS 반영에 최대 몇시간 걸릴수 있습니다. nslookup 도메인 으로 IP가 제대로 나오는지 확인하시고
서버 방화벽에서 80, 443 포트가 열려있는지도 확인하세요.')
Question.create!(created_at: '2026-11-18 20:43:00', updated_at: '2026-11-18 20:43:00', id: 23, program_language_id: 2, question_category_id: 3, user_id: 31, title: 'before_action 특정 액션만 제외하는 방법', content: '
로그인 체크를 before_action 으로 했는데 index, show 는 로그인 없이 보이게 하고 싶어요.')
Answer.create!(created_at: '2026-11-20 02:08:00', updated_at: '2026-11-20 02:08:00', user_id: 13, question_id: 23, content: 'before_action :authenticate_user!, except: [:index, :show]
이렇게 except 옵션 쓰면 됩니다. 반대로 only 도 있습니다.')
Question.create!(created_at: '2026-11-19 17:05:00', updated_at: '2026-11-19 17:05:00', id: 24, program_language_id: 1, question_category_id: 6, user_id: 22, title: '기간별 예약 프로그램을 처리하려고 하는데요', content: '
몇일 부터 몇일 까지 이렇게 선택하는데
만약 2024 - 5 - 8 부터 2024 - 5 - 12 일 이라고 할때
9일 10일 11일 은 예약을 못하잖아요 그럼 데이터베이스도 이 중간날자를 따로 구해서 데이터베이스에 예약정보를 넣고
예약을 막으려고하는데 보통 이렇게 처리하는게 좋을까요??
다른분들은 어떤식으로 처리하는지 궁금해서요
')
Answer.create!(created_at: '2026-11-21 01:51:00', updated_at: '2026-11-21 01:51:00',  user_id: 3, question_id: 24, content: '
그렇게 처리하면 안됩니다!!
시작하고 끝날짜만 넣어도 가능하기 때문입니다.

http://www.gurubee.net/article/50256
')
Question.create!(created_at: '2026-11-20 16:41:00', updated_at: '2026-11-20 16:41:00', id: 25, program_language_id: 6, question_category_id: 2, user_id: 6, title: '스프링부트 jar 실행시 한글 깨짐', content: '
IDE 에서는 괜찮은데 java -jar 로 실행하면 로그 한글이 깨집니다.
인텔리제이에서 실행하면 로그에 한글이 잘 나오는데
gradle 로 빌드해서 윈도우 서버에서 java -jar app.jar 로 실행하면 "?쒓?" 이런식으로 나와요.
소스 파일 인코딩은 전부 UTF-8 로 되어있습니다.
')
Answer.create!(created_at: '2026-11-21 14:03:00', updated_at: '2026-11-21 14:03:00', user_id: 29, question_id: 25, content: 'java -Dfile.encoding=UTF-8 -jar app.jar 로 실행해보세요. 윈도우 콘솔이면 chcp 65001 도 필요합니다.')
Question.create!(created_at: '2026-11-21 15:17:00', updated_at: '2026-11-21 15:17:00', id: 26, program_language_id: 7, question_category_id: 4, user_id: 1, title: 'div 가운데 정렬 어떻게 하나요', content: '
가로 세로 모두 가운데 정렬하고 싶은데 잘 안되네요 ㅠㅠ
로그인 박스를 화면 정중앙에 두고 싶습니다.
margin: 0 auto 로 가로 정렬은 되는데 세로는 위에 붙어있어요.
vertical-align: middle 도 넣어봤는데 아무 변화가 없습니다.
')
Answer.create!(created_at: '2026-11-22 19:35:00', updated_at: '2026-11-22 19:35:00', user_id: 23, question_id: 26, content: '부모에 display: flex; justify-content: center; align-items: center; 주면 끝입니다.
또는 display: grid; place-items: center; 도 됩니다.')
Answer.create!(created_at: '2026-11-23 00:03:00', updated_at: '2026-11-23 00:03:00', user_id: 24, question_id: 26, content: '부모 높이가 지정이 안되어 있으면 세로 정렬이 안되는것처럼 보여요. height 도 확인해보세요')
Question.create!(created_at: '2026-11-22 14:53:00', updated_at: '2026-11-22 14:53:00', id: 27, program_language_id: 2, question_category_id: 1, user_id: 30, title: 'production 환경에서 css가 안 나와요', content: '
로컬에서는 잘 나오는데 서버에 올리니 css, js가 전부 404 입니다.
화면은 나오는데 스타일이 하나도 안 먹은 상태로 나와요.
브라우저 개발자도구 보면 /assets/application-xxxx.css 파일을 못 찾는다고 나옵니다.
서버는 nginx + puma 로 띄웠고 RAILS_ENV=production 으로 실행했습니다.
')
Answer.create!(created_at: '2026-11-23 20:11:00', updated_at: '2026-11-23 20:11:00', user_id: 11, question_id: 27, content: 'RAILS_ENV=production rails assets:precompile 실행하셨나요?
그리고 nginx 설정에서 public 폴더를 root 로 잡아줬는지 확인하세요.')
Answer.create!(created_at: '2026-11-24 00:39:00', updated_at: '2026-11-24 00:39:00', user_id: 12, question_id: 27, content: '저도 같은 문제였는데 precompile 하니까 해결됐어요. capistrano 쓰시면 자동으로 해줍니다.')
Question.create!(created_at: '2026-11-23 13:29:00', updated_at: '2026-11-23 13:29:00', id: 28, program_language_id: 6, question_category_id: 1, user_id: 5, title: '톰캣 8080 포트 이미 사용중', content: '
톰캣 실행하면 Address already in use 가 나옵니다.
<code>java.net.BindException: Address already in use: bind</code>
이클립스에서 서버 실행하다가 에러가 나서 창을 그냥 닫았는데 그 다음부터 계속 이러네요.
컴퓨터를 재부팅하면 되긴 하는데 매번 재부팅할수도 없고, 다른 방법이 있을까요?
')
Answer.create!(created_at: '2026-11-24 23:22:00', updated_at: '2026-11-24 23:22:00', user_id: 28, question_id: 28, content: 'lsof -i :8080 (윈도우는 netstat -ano | findstr 8080) 으로 어떤 프로세스가 쓰는지 확인하고 종료하세요.
이전에 실행한 톰캣이 안 꺼진 경우가 대부분입니다.')
Question.create!(created_at: '2026-11-24 11:58:00', updated_at: '2026-11-24 11:58:00', id: 29, program_language_id: 5, question_category_id: 3, user_id: 4, title: '파이썬 크롤링 할때 403 에러', content: '
requests 로 사이트를 가져오면 403 Forbidden 이 나옵니다. 브라우저로는 잘 열려요.')
Answer.create!(created_at: '2026-11-25 20:44:00', updated_at: '2026-11-25 20:44:00', user_id: 27, question_id: 29, content: 'User-Agent 헤더를 확인하는 사이트들이 많습니다. 다만 사이트 이용약관과 robots.txt 는 꼭 확인하고 크롤링하세요.')
Question.create!(created_at: '2026-11-25 10:34:00', updated_at: '2026-11-25 10:34:00', id: 30, program_language_id: 2, question_category_id: 4, user_id: 12, title: 'turbo 쓰니까 자바스크립트가 한번만 실행돼요', content: '
페이지 이동하면 DOMContentLoaded 에 넣은 코드가 실행이 안됩니다.
<code>document.addEventListener("DOMContentLoaded", () => { initDatepicker(); });</code>
처음 접속하거나 새로고침하면 달력이 잘 나오는데
링크 눌러서 다른 페이지 갔다 오면 달력이 안 붙어요. 새로고침하면 또 됩니다.
')
Answer.create!(created_at: '2026-11-26 14:52:00', updated_at: '2026-11-26 14:52:00', user_id: 35, question_id: 30, content: '터보는 페이지를 새로 로드하지 않아서 DOMContentLoaded 가 처음 한번만 발생합니다.
document.addEventListener("turbo:load", ...) 로 바꾸거나 Stimulus 를 쓰세요.')
Question.create!(created_at: '2026-11-26 09:10:00', updated_at: '2026-11-26 09:10:00', id: 31, program_language_id: 1, question_category_id: 5, user_id: 21, title: 'unique FK관련 처리시 방법 문의드립니다.', content: '
  unique한 FK가 있을때 처리하는 방법 문의드립니다.
  SELECT하고 해당 키가 있으면  INSERT하고  없으면 UPDATE하는 코드를 짜려고 하는데 저렇게 처리하면될까요??
')
Answer.create!(created_at: '2026-11-27 17:49:00', updated_at: '2026-11-27 17:49:00',  user_id: 2, question_id: 31, content: '
   SELECT으로 존재 검사하고 INSERT, UPDATE하는 코드 다 버리세요 <= 저런 코드를 쓰는 프로그래머는 "나는 하수다" 인증하는것입니다.
   아예 그렇게 쓰라고 만든게 ON DUPLICATE KEY UPDATE 입니다.
   보통은 필요없지만
   ON DUPLICAKET KEY UPDATE 처리의 리턴값으로도 INSERT되었는지 UPDATE되었는지 판단 할 수 있습니다.
   혹시 필요하면 리턴값을 이용하면 됩니다.
')
Question.create!(created_at: '2026-11-27 22:24:00', updated_at: '2026-11-27 22:24:00', id: 32, program_language_id: 2, question_category_id: 3, user_id: 18, title: '날짜표시 예쁘게 하려면 어떻게 하나요?', content: '날짜 나오게 하면 2024-01-01 이런식으로 나오는데
이거 다른 방법으로 예쁘게 나오게 만들수 있나요?')
Answer.create!(created_at: '2026-11-29 02:35:00', updated_at: '2026-11-29 02:35:00', user_id: 39, question_id: 32, content: '날짜 나오게 하려면 <%= I18n.l article.created_at.to_date, :format => :long %>
이런식으로 하면 2023년 12월 30일 (토)이런 날짜로 나오고
<%= time_ago_in_words article.created_at.to_date %> 로 하면 몇일전, 몇주전, 몇년전  이런식으로 표시 되며 해당 표시 방법은
config/locales/ko.yml 에서 설정하면 됩니다.
예)
  datetime:
    distance_in_words:
      about_x_hours:
        one: 약 한 시간
        other: 약 %{count}시간
      about_x_months:
        one: 약 한 달
        other: 약 %{count}달
      about_x_years:
        one: 약 일 년
        other: 약 %{count}년
      almost_x_years:
        one: 일 년 이하
        other: ! %{count}년 이하
      half_a_minute: 30초
')
Question.create!(created_at: '2026-11-28 21:00:00', updated_at: '2026-11-28 21:00:00', id: 33, program_language_id: 4, question_category_id: 4, user_id: 40, title: 'async await 순서대로 실행이 안돼요', content: '
forEach 안에서 await 를 썼는데 순서대로 실행이 안 됩니다.
<code>ids.forEach(async (id) => { const res = await fetch("/api/items/" + id); console.log(await res.json()); }); console.log("끝");</code>
1, 2, 3 순서대로 가져온 다음 "끝" 이 찍혀야 하는데
"끝" 이 제일 먼저 나오고 나머지도 순서가 매번 다르게 나와요. await 를 썼는데 왜 안 기다리는 걸까요?
')
Answer.create!(created_at: '2026-11-30 01:11:00', updated_at: '2026-11-30 01:11:00', user_id: 22, question_id: 33, content: 'forEach 는 await 를 기다려주지 않습니다. for...of 문으로 바꾸세요.
동시에 실행해도 되면 Promise.all 을 쓰시면 되고요.')
Question.create!(created_at: '2026-11-29 20:36:00', updated_at: '2026-11-29 20:36:00', id: 34, program_language_id: 2, question_category_id: 2, user_id: 27, title: 'bundle install 할때 pg gem 설치 실패', content: '
bundle install 하면 pg gem 에서 "Can\'t find the libpq-fe.h header" 애러가 나면서 멈춥니다.
어떻게 해결하나요?')
Answer.create!(created_at: '2026-11-30 22:33:00', updated_at: '2026-11-30 22:33:00', user_id: 8, question_id: 34, content: 'postgresql 개발 헤더가 없어서 그렇습니다.
우분투는 sudo apt install libpq-dev, 맥은 brew install libpq 설치 후 다시 bundle install 해보세요.')
Question.create!(created_at: '2026-11-30 17:58:00', updated_at: '2026-11-30 17:58:00', id: 35, program_language_id: 2, question_category_id: 2, user_id: 23, title: 'rake 실행시 애러', content: '
rake 실행하는데 이런게 애러메시지 나면서 안되는데 어떻게 해야하나요?
rake aborted!
Gem::LoadError: You have already activated rake 13.2.1, but your Gemfile requires rake 13.1.0. Prepending `bundle exec` to your command may solve this. (Gem::LoadError)
')
Answer.create!(created_at: '2026-12-02 03:51:00', updated_at: '2026-12-02 03:51:00',  user_id: 4, question_id: 35, content: '
Gemfile.lock의 rake버전과 현제 버전이 달라서 그런겁니다.
메세지 설명대로 bundle exec rake로 실행하거나
다른 방법으로는 Gemfile.lock을 삭제하고 다시 bundle install해주면 그냥 rake를 쓸 수 있습니다.
')
Question.create!(created_at: '2026-12-01 16:34:00', updated_at: '2026-12-01 16:34:00', id: 36, program_language_id: 1, question_category_id: 6, user_id: 8, title: 'git push 했는데 rejected 나와요', content: '
! [rejected] master -> master (fetch first) 라고 나오면서 푸시가 안됩니다.')
Answer.create!(created_at: '2026-12-02 15:10:00', updated_at: '2026-12-02 15:10:00', user_id: 31, question_id: 36, content: '원격에 내 로컬에 없는 커밋이 있어서 그렇습니다. git pull --rebase 후에 다시 push 하세요.
절대 생각없이 push --force 하지 마세요. 동료 커밋 날아갑니다.')
Question.create!(created_at: '2026-12-02 15:10:00', updated_at: '2026-12-02 15:10:00', id: 37, program_language_id: 2, question_category_id: 3, user_id: 29, title: 'strong parameters 에러 ForbiddenAttributesError', content: '
@user = User.new(params[:user]) 이렇게 했더니 ActiveModel::ForbiddenAttributesError 가 납니다.')
Answer.create!(created_at: '2026-12-03 19:21:00', updated_at: '2026-12-03 19:21:00', user_id: 10, question_id: 37, content: 'params 를 그대로 넣으면 안되고 허용할 값만 지정해야 합니다.

<code>def user_params
  params.require(:user).permit(:name, :email)
end</code>
User.new(user_params) 로 바꾸세요.')
Question.create!(created_at: '2026-12-03 14:46:00', updated_at: '2026-12-03 14:46:00', id: 38, program_language_id: 2, question_category_id: 2, user_id: 33, title: 'rbenv install 할때 openssl 애러', content: '
rbenv install 3.3.0 하는데 openssl 관련 애러가 나면서 빌드 실패합니다.')
Answer.create!(created_at: '2026-12-04 23:32:00', updated_at: '2026-12-04 23:32:00', user_id: 15, question_id: 38, content: 'libssl-dev(우분투), openssl(맥) 설치가 필요합니다.
맥이면 RUBY_CONFIGURE_OPTS="--with-openssl-dir=$(brew --prefix openssl@3)" rbenv install 3.3.0 으로 해보세요.')
Question.create!(created_at: '2026-12-04 13:22:00', updated_at: '2026-12-04 13:22:00', id: 39, program_language_id: 2, question_category_id: 5, user_id: 28, title: '마이그레이션 잘못 했는데 되돌리는 방법?', content: '
컬럼명을 오타로 만들어서 마이그레이션을 실행해버렸습니다. 되돌릴수 있나요?
<code>add_column :users, :phnoe, :string</code>
phone 으로 만들어야 하는데 phnoe 로 만들어버렸어요.
아직 로컬 개발 DB 에만 반영됐고 다른 사람한테 공유는 안한 상태입니다.
')
Answer.create!(created_at: '2026-12-05 16:26:00', updated_at: '2026-12-05 16:26:00', user_id: 9, question_id: 39, content: 'rails db:rollback 하면 마지막 마이그레이션이 취소됩니다.
마이그레이션 파일 수정하고 다시 rails db:migrate 하세요.
단, 이미 실서버에 반영된 거라면 rename_column 하는 새 마이그레이션을 만드는게 맞습니다.')
Question.create!(created_at: '2026-12-05 11:51:00', updated_at: '2026-12-05 11:51:00', id: 40, program_language_id: 7, question_category_id: 4, user_id: 2, title: '모바일에서만 가로 스크롤이 생겨요', content: '
PC에서는 괜찮은데 모바일에서 오른쪽으로 화면이 밀립니다.
크롬 개발자도구로 모바일 화면 보면 오른쪽에 빈 공간이 조금 생기고 좌우로 흔들려요.
body 에 overflow-x: hidden 넣으면 일단 안보이긴 하는데 이게 맞는 방법인지 모르겠습니다.
원인을 어떻게 찾아야 할까요?
')
Answer.create!(created_at: '2026-12-06 18:16:00', updated_at: '2026-12-06 18:16:00', user_id: 25, question_id: 40, content: '폭이 넘치는 요소가 있는겁니다. 개발자도구에서 * { outline: 1px solid red } 넣어보면 바로 찾을수 있어요.
img { max-width: 100% } 와 viewport 메타태그도 확인하세요.')
Question.create!(created_at: '2026-12-06 10:27:00', updated_at: '2026-12-06 10:27:00', id: 41, program_language_id: 2, question_category_id: 1, user_id: 15, title: 'capistrano deploy sshkit 애러', content: 'capistrano deploy하는데
sshkit rescue in block (2 levels) : Exception while executing as deploy@deploy_server: fingerprint does not match xxx in execute SSHKit::Runner::ExecuteError
애러 나오는면서 중지 되는데 어떻게 해결해야될까요?')
Answer.create!(created_at: '2026-12-07 09:03:00', updated_at: '2026-12-07 09:03:00', user_id: 38, question_id: 41, content: 'deploy.rb에 "set :ssh_options, verify_host_key: :never" 추가해주시면 넘어갑니다.')
Question.create!(created_at: '2026-12-07 09:03:00', updated_at: '2026-12-07 09:03:00', id: 42, program_language_id: 3, question_category_id: 1, user_id: 34, title: 'php.ini 수정했는데 적용이 안돼요', content: '
upload_max_filesize 를 늘렸는데 계속 2M 제한이 걸립니다.
/etc/php/8.2/cli/php.ini 파일에서 upload_max_filesize = 50M 으로 바꾸고 저장했습니다.
그런데 사이트에서 파일 올려보면 여전히 2M 넘는 파일은 업로드가 안되고
phpinfo() 찍어봐도 2M 로 나오네요. nginx + php-fpm 쓰고 있습니다.
')
Answer.create!(created_at: '2026-12-08 18:56:00', updated_at: '2026-12-08 18:56:00', user_id: 16, question_id: 42, content: 'php --ini 로 실제 사용되는 ini 파일 경로를 확인하세요. CLI와 FPM이 다른 파일을 쓰는 경우가 많습니다.
수정 후 php-fpm 재시작도 필요하고 post_max_size 도 같이 늘려야 합니다.')

# ---------------------------------------------------------------- 자유게시판
Talk.create!(created_at: '2026-11-03 10:48:00', updated_at: '2026-11-03 10:48:00', id: 29, user_id: 17, title: 'MS 클라우드(Azure) 좋네요??', tag_list: 'azure, MS, 가상서버, 클라우드,서버, IIS', content: '
예전에 해볼라고 깔작대다가 안하고 AWS만 쓰고 있었는데

이번  AWS사태도 있고 해서 옮길라고 해봤더니

인터페이스를 비롯해서 여러면에서 마음에 드네요


무료1년으로 주는 사양도 지금 유료로 쓰는 AWS보다도 좋은듯? -.-;;

VScode도 그렇고 이번 Azure까지 MS팬 될 듯, 아 IIS,MSSQL도 좋아합니다

단지 OS는 집이던 회사던 리눅스지만..  ㅎㅎ')
Talk.create!(created_at: '2026-11-04 09:24:00', updated_at: '2026-11-04 09:24:00', id: 30, user_id: 10, title: '네카라쿠배 면접 후기', tag_list: '면접, 취업', content: '
코딩테스트는 통과했는데 기술 면접에서 떨어졌습니다.
CS 기초(운영체제, 네트워크) 공부 다시 해야겠네요.
')
Talk.create!(created_at: '2026-11-05 22:38:00', updated_at: '2026-11-05 22:38:00', id: 31,  user_id: 26, title: '최고로 재미있는 게임 추천합니다.', tag_list: 'openttd, 게임, 추천',
content: '해도해도 재미있고 중독성 엄청나서 시작하기가 무서운 게임입니다.
저는 게임에 중독되고 그런 사람 아닌데
이 게임하면서 48시간 연속 몇번씩 넘기게 했던 게임입니다.....
다들 중독되어 폐인되어서 내 경쟁상대에서 멀어지세요~~. ㅋㅋㅋㅋ
안 해본 사람들은 무조건 해보세요~

https://www.openttd.org/
필수 확장팩  : Zbase깔아야 그래픽 좋아짐,  안깔았을때도 그래픽은 90년대 감성 그래픽
')
Talk.create!(created_at: '2026-11-06 21:14:00', updated_at: '2026-11-06 21:14:00', id: 32, user_id: 21, title: '이번달 카드값 실화냐', tag_list: '호갱, 지름', content: '
키보드, 마우스, 모니터암, 의자까지 한달에 다 샀더니...
장비빨로 코딩 실력이 늘면 좋겠네요
')
Talk.create!(created_at: '2026-11-07 20:50:00', updated_at: '2026-11-07 20:50:00', id: 33, user_id: 8, title: '개발 서적 버리기 힘들어요', tag_list: '책, 저장강박증', content: '
PHP4 책, 자바 1.4 책 아직 가지고 있습니다.
다시 볼일 없는거 아는데 못 버리겠어요
')
Talk.create!(created_at: '2026-11-08 17:12:00', updated_at: '2026-11-08 17:12:00', id: 34, user_id: 12, title: '레일즈 8 업그레이드 해봤습니다', tag_list: '레일즈, 업그레이드', content: '
redis 없이 solid_queue, solid_cache 로 돌아가는게 신기하네요.
sqlite 로 실서버 운영도 충분히 가능해졌습니다.
')
Talk.create!(created_at: '2026-11-09 16:48:00', updated_at: '2026-11-09 16:48:00', id: 35, user_id: 10, title: '박 공주님 당선되었을때', content: '한국은 희망없다.
  중국으로 이민가볼까 해서 살펴봤는데 중국은 이민 안 받더라고요, 세계적 명성 높은 경우만 가능할때 있음
그 때 그냥 동남아 쪽도 알아봤어야 되나....')
Talk.create!(created_at: '2026-11-10 15:24:00', updated_at: '2026-11-10 15:24:00', id: 36, user_id: 25, title: '개발자 채용 공고 보면 웃겨요', tag_list: '채용, 신입', content: '
신입 모집인데 경력 3년 이상 우대, 풀스택 가능자, 디자인 가능자 우대...
그냥 혼자 회사 하나 만들라는 소리 같네요
')
Talk.create!(created_at: '2026-11-11 14:00:00', updated_at: '2026-11-11 14:00:00', id: 37, user_id: 36, title: '야근 3일째입니다', tag_list: '야근, 회사', content: '
기획이 매일 바뀌네요.
어제 만든거 오늘 다 엎었습니다. 내일은 뭘 엎을까요

월요일에는 목록 화면이 표 형식이었다가, 화요일에는 카드 형식, 오늘은 다시 표로 돌아왔습니다.
git 히스토리 보면 같은 파일 되돌리기만 몇번째인지 모르겠어요.
요구사항은 문서로 정리해서 확정받고 작업하자고 다음 회의때 꼭 말해야겠습니다.
')
Talk.create!(created_at: '2026-11-12 13:36:00', updated_at: '2026-11-12 13:36:00', id: 38, user_id: 3, title: '리눅스 데스크탑 3년 사용기', tag_list: '리눅스, 젠투', content: '
처음엔 한글입력 때문에 고생했는데 이제는 윈도우보다 편합니다.
게임만 안하면 리눅스 데스크탑 충분히 쓸만해요.
')
Talk.create!(created_at: '2026-11-13 11:05:00', updated_at: '2026-11-13 11:05:00', id: 39, user_id: 37, title: '술먹고 커밋하면 안되는 이유', tag_list: '술, 커밋, 삽질', content: '
어제 회식하고 집에 와서 버그 하나 고친다고 커밋했는데
아침에 보니 master 에 직접 푸시했네요...
팀장님 메시지가 10개 와있습니다.
')
Talk.create!(created_at: '2026-11-14 10:41:00', updated_at: '2026-11-14 10:41:00', id: 40, user_id: 13, title: '개발자 회식 문화 어떤가요', tag_list: '회식, 술', content: '
저희 회사는 회식때 장애 이야기만 합니다.
술먹고도 서버 걱정하는게 개발자인가 봐요

1차는 지난달 DB 장애 회고, 2차는 레거시 코드 욕, 3차쯤 가면 누군가 노트북 꺼내서 로그 확인합니다.
그래도 강제로 끝까지 가자는 분위기는 없어서 좋아요.
다른 회사 개발팀은 회식 어떻게 하시나요?
')
Talk.create!(created_at: '2026-11-15 09:17:00', updated_at: '2026-11-15 09:17:00', id: 41, user_id: 14, title: '모니터 암 강추합니다', tag_list: '모니터암, 지름', content: '
책상이 넓어지고 높이 조절이 자유로워서 목이 편해졌어요.
3만원짜리 사도 충분합니다.
')
Talk.create!(created_at: '2026-11-16 22:31:00', updated_at: '2026-11-16 22:31:00', id: 42, user_id: 15, title: '불법복제 절대로 안되요', tag_list: '불법복제, 정품사용', content: '
예전에는 저도 mp3고 영화고 불법다운받어 썼었는데
그 때도 10손가락에 뽑을 정도였지요 <= 비겁한 변명입니다

그러다가 나쁜것이라는것을 점점 더 알게 되고 불법은 안 한지 10년은 넘은것 같네요
노래도 결제해서 듣고, 영화는 영화관 가서 보고 아니면 마냥 기달리면 케이블 TV에서 해주니  불법을 저지를 일이 없지요
특히 프로그램을 만드는 우리, 회사에서 불법프로그램 쓰는것은 정말 말이 안됨
지네도 만들어서 납품하고 돈 못받아도 할 말 없는것이지요
그런데 당당히 불법 프로그램 써서 돈 버는거 보면 참 어이가 없음, 사장들 마인드가 글러 먹었음,  왜 요즘은 단속 안하지요??

윈도우나 오피스, 포토샵등 프로그램도 돈 주고 정품 써야지요
저는 불법 안 저지르고 리눅스에 오픈 오피스 씁니다.')
Talk.create!(created_at: '2026-11-17 21:07:00', updated_at: '2026-11-17 21:07:00', id: 43, user_id: 15, title: '비밀번호 평문 저장하는 사이트 아직도 있네요', tag_list: '보안, 비밀번호', content: '
비밀번호 찾기 했더니 메일로 비밀번호를 그대로 보내주네요.
암호화(bcrypt)는 기본입니다. 제발...
')
Talk.create!(created_at: '2026-11-18 20:43:00', updated_at: '2026-11-18 20:43:00', id: 44, user_id: 16, title: '사이드 프로젝트 끝까지 해본적 있으세요?', tag_list: '사이드프로젝트', content: '
시작은 매번 하는데 끝까지 간적이 없습니다.
도메인만 20개 사놨어요 ㅋㅋ

아이디어 떠오르면 도메인부터 사고, 로그인 기능까지 만들고, 그 다음에 흐지부지...
이번에는 기능을 딱 하나만 정해서 2주 안에 배포까지 해보려고 합니다.
끝까지 완성해보신 분들은 어떻게 동기 유지하셨는지 궁금하네요.
')
Talk.create!(created_at: '2026-11-19 17:05:00', updated_at: '2026-11-19 17:05:00', id: 45, user_id: 23, title: '재택근무 2년째, 장단점', tag_list: '재택근무', content: '
출퇴근 시간 아껴서 좋은데 사람을 안만나니 말이 줄었어요.
일주일에 한번은 카페에서 일합니다.
')
Talk.create!(created_at: '2026-11-20 16:41:00', updated_at: '2026-11-20 16:41:00', id: 46, user_id: 16, title: '대단한 여성프로그래머들', content: '
뭐 최초의 프로그래머가 여성인 "에이다"인것은 알았지만
호퍼는 몰랐었네요
<a href="https://namu.wiki/w/%EA%B7%B8%EB%A0%88%EC%9D%B4%EC%8A%A4%20%ED%98%B8%ED%8D%BC" target="_blank">호퍼</a>
컴파일러도 그랬군요, 코볼도 만들었고, 디버그도 최초로 했고


최초의 프로그래머가 여자이고 발전에도 저렇게 많이 공헌을 했는데,
저런거 보면 프로그래밍은 여자가 하기에 좋은 직업인것 같은데
왜 여자프로그래머는 이리 적을까요? 한국만 그런가?
여성들도 프로그래밍의 세계로 와서 여자 프로그래머가 50%가 넘었으면 좋겠습니다.


  ///////////////////////////////////
에이다 아버지가 바이런인거 알고 진짜 신기하다고 생각했는데, 피는 못 속이는게 이런건가요?
서로 교류라도 많이 했었으면 역사가 더 재미있었을듯한데 아쉽네요')
Talk.create!(created_at: '2026-11-21 15:17:00', updated_at: '2026-11-21 15:17:00', id: 47, user_id: 4, title: '중고 노트북 호갱 당했어요', tag_list: '호갱, 중고', content: '
배터리 성능 좋다고 해서 샀는데 30분이면 꺼집니다.
중고 노트북 살때는 배터리 사이클 꼭 확인하세요.
')
Talk.create!(created_at: '2026-11-22 14:53:00', updated_at: '2026-11-22 14:53:00', id: 48, user_id: 9, title: '병원 전산 시스템 너무 느려요', tag_list: '병원, 레거시', content: '
간호사로 일하는데 병원 프로그램이 너무 느리고 불편해요.
그래서 코딩 배우기 시작했습니다 ㅎㅎ 언젠가 직접 고쳐보고 싶네요.
')
Talk.create!(created_at: '2026-11-23 13:29:00', updated_at: '2026-11-23 13:29:00', id: 49,  user_id: 33, title: '제발 맥북프로 좀 사지마', content: '
참 우리나라에 부자들 많긴 많나봐
초보라고 하면서 맥북프로 수백만원 짜리 척척 사고
자기돈 자기가 쓰는거 뭐라고 하기 뭣 하지만
그렇다 하더라도 굳이 그렇게 돈 낭비 할 필요 까지는 없는데

제발 우선 맥북에어로 써보고 쓰란 말이야
에어면 충분한데 프로도 아닌 놈들이 뭔 프로야
지들이 뭐 대단한것 한다고 수백만원을 다른나라에 기업에 가져다 바치는지
프로는 니가 그걸로 그정도 살 수 있는 돈 벌면 그 때 사란 말이야

이놈의 허세문화가 정말 문제지
애플이 참 급나누기 장사로 잘 해처먹네

세계적으로 맥북프로 구입 비율과 한국의 비율 통계 같은거 없나 모르겠네??
')
Talk.create!(created_at: '2026-11-24 11:58:00', updated_at: '2026-11-24 11:58:00', id: 50, user_id: 29, title: '올해 회고', tag_list: '회고', content: '
올해는 커뮤니티 운영하면서 블로그 글도 꽤 썼네요.
내년에는 강좌 영상도 만들어볼 생각입니다.
')
Talk.create!(created_at: '2026-11-25 10:34:00', updated_at: '2026-11-25 10:34:00', id: 51, user_id: 24, title: '오래된 서버 이전 작업 끝', tag_list: '서버, 이전', content: '
CentOS 6 에서 돌던 사이트를 데비안으로 옮겼습니다.
PHP 5.3 → 8.3 올리느라 고칠게 산더미였네요.
')
Talk.create!(created_at: '2026-11-26 09:10:00', updated_at: '2026-11-26 09:10:00', id: 52, user_id: 19, title: '공공기관 사이트 액티브X 아직도...', tag_list: '액티브X, 공공기관', content: '
연말정산 하려고 들어갔는데 보안프로그램 5개 설치하라고 나오네요.
2020년대 맞나요
')
Talk.create!(created_at: '2026-11-27 22:24:00', updated_at: '2026-11-27 22:24:00', id: 53, user_id: 38, title: '기계식 키보드 샀어요', tag_list: '키보드, 지름', content: '
적축으로 샀는데 손목이 편하네요.
옆자리 분이 시끄럽다고 하셔서 저소음 적축으로 다시 사야할듯 ㅠㅠ
')
Talk.create!(created_at: '2026-11-28 21:00:00', updated_at: '2026-11-28 21:00:00', id: 54, user_id: 1, title: '개발자 거북목 스트레칭 공유', tag_list: '건강, 거북목', content: '
1시간에 한번씩 턱 당기기 10회
어깨 으쓱했다가 툭 떨어뜨리기 10회
모니터는 눈높이에 맞추세요. 노트북 그대로 쓰면 목 나갑니다.
')
Talk.create!(created_at: '2026-11-29 20:36:00', updated_at: '2026-11-29 20:36:00', id: 55, user_id: 12, title: 'PHP is King', tag_list: 'PHP', content: '
ㅋㅋㅋㅋ

역시 웹 언어는 PHP가 짱이지요?? ㅋㅎ

<a href="https://www.reddit.com/r/ProgrammerHumor/comments/lwhqp8/php_is_king/" target="_blank">PHP is King</a>

이 짤 응용한것은 언제봐도 웃기네요

<a href="https://www.reddit.com/r/ProgrammerHumor/comments/p9u8uy/so_php_is_dead_right_its_not_dead_it_is_evolving/ target="_blank">so_php_is_dead_right_its_not_dead_it_is_evolving</a>

PHP관련 개발자들중에도 뛰어난 사람이 많은거겠지요??, 오픈소스로 참여해서 저런 성과를 올리는건가??
PHP8은 이제 까일 거리 없어진거 아닌가요??
')
Talk.create!(created_at: '2026-11-30 17:58:00', updated_at: '2026-11-30 17:58:00', id: 56, user_id: 17, title: '클라우드 요금 폭탄 맞았습니다', tag_list: '클라우드, 요금', content: '
테스트로 만든 인스턴스 안 끄고 한달 놔뒀더니 30만원 나왔어요.
예산 알림 꼭 설정해두세요.
')
Talk.create!(created_at: '2026-12-01 16:34:00', updated_at: '2026-12-01 16:34:00', id: 57, user_id: 18, title: '코딩 독학 6개월 후기', tag_list: '독학, 공부', content: '
HTML, CSS 부터 시작해서 이제 레일즈로 간단한 게시판 만들수 있게 됐어요.
이 커뮤니티 블로그 강좌 많이 도움됐습니다 감사해요!
')
Talk.create!(created_at: '2026-12-02 15:10:00', updated_at: '2026-12-02 15:10:00', id: 58, user_id: 13, title: '한국표준금거래소 작업 주의하세요', tag_list: '사기꾼', content: '
일 시키고 돈 안주는 인간 쓰레기 사장(배*수)입니다.
갑자기 도와달라고 전화와서 해줬더니 결과물 받고서는 바로 배째기 시전하는 우리가 아는 패턴의 전형적인 쓰레기 인간입니다.

다른 피해자들이 없기를 바랍니다.')
Talk.create!(created_at: '2026-12-03 14:46:00', updated_at: '2026-12-03 14:46:00', id: 59,  user_id: 27, title: '저 왜 pornhub 잘 나오는거지요?', tag_list: 'pornhub, 개한민국, 헬조선',
              content: '어느날 부터인가 pornhub잘 나오네요

VPN그런거 한적 없고요

개발환경 만들면서 수없이 설치,설정등은 한적 있어요

그래서 보니 집네트워크 때문인가 해서 보니 다른컴퓨터는 안되고 지금 메인컴(노트북)만 되고요

컴퓨터 때문인가 해서보니 다른데서는 차단 되네요



여기 집네트워크+메인컴의 조합이여야지만 나오는 듯 한데요

어찌 된 일일까요?



이렇게 좋은 pornhub 차단하는 우리나라 X같은 나라
')
Talk.create!(created_at: '2026-12-04 13:22:00', updated_at: '2026-12-04 13:22:00', id: 60, user_id: 39, title: 'ChatGPT, Claude 코딩에 쓸만한가요?', tag_list: 'AI, 코딩', content: '
요즘 AI 한테 코드 짜달라고 하면 꽤 잘 짜주네요.
그래도 테스트 없이 그대로 붙여넣으면 나중에 고생합니다.
코드 리뷰는 꼭 하세요.
')
Talk.create!(created_at: '2026-12-05 11:51:00', updated_at: '2026-12-05 11:51:00', id: 61,  user_id: 30, title: '우분투 쓰레기 되었네', tag_list: '우분투, 리눅스', content: '
쌍욕 나오는 ubuntu snap 패키지 관리

원래 젠투(gentoo) 리눅스 쓰다가 우분투로 최근 몇 년간 썼었음

이제 그냥 우분투 쓰면 되겠구나 하고 쓰는데

snap이 처음 나왔을때 부터 점점 빡치게 하더니

이번 버전 깔아보니 이상하게 너무 느린것임, 알고보니 snap 이라 그랬음

snap으로 깔려있는거 지우고 deb으로 설치하니 원래대로 바로 됨

다른 프로그램과의 연동도 안되는 것임, 알고보니 snap 때문이였음

snap 싹 지우고 deb으로 바꾸려고 해보니 그러느니 그냥 gentoo로 돌아가는게 나은것 같음



우분투 싹 지우고 gentoo로 돌아옴

오랜만에 하니 커널컴파일하고, nvidia-drivers설치, X설정 부분에서 헤멧지만 AI 도움으로 이제 다 쉽게 해결

역시 gentoo 가 짱이네

앞으로는 영원히 우분투 버리고 gentoo로만 써야겠다.
')
Talk.create!(created_at: '2026-12-06 10:27:00', updated_at: '2026-12-06 10:27:00', id: 62, user_id: 14, title: '손목터널증후군 조심하세요', content: '
오랜시간 마우스 쓰시는 분들은 일반 마우스는 쓰면 안되고
손목에 안 좋은 느낌 오시는 분들은 당장 버티컬 마우스로 바꾸세요
저도 방심하고 오랜시간 일반 마우스 쓰다가 터널증후군 증상 와서 바로 버티컬 마우스로 바꿔 쓴 이후로는 괜찮아졌습니다.')
Talk.create!(created_at: '2026-12-07 09:03:00', updated_at: '2026-12-07 09:03:00', id: 63, user_id: 11, title: '외주 견적 너무 싸게 부르지 마세요', tag_list: '외주, 견적', content: '
쇼핑몰 만들어달라면서 50만원 부르는 분들 계십니다.
싸게 해주면 시장 전체가 망가집니다. 제값 받읍시다.
')

# ---------------------------------------------------------------- 마켓
Market.create!(created_at: '2026-11-08 17:12:00', updated_at: '2026-11-08 17:12:00', user_id: 25, title: '쇼핑몰 PG 결제 연동 작업', content: '
기존 쇼핑몰에 토스페이먼츠 결제 연동 작업입니다.
기간 2주, PHP 가능하신 분 연락주세요.
')
Market.create!(created_at: '2026-11-09 16:48:00', updated_at: '2026-11-09 16:48:00', user_id: 26, title: '병원 예약 시스템 개발', content: '
온라인 예약, 문자 알림 기능이 있는 예약 시스템 개발 의뢰합니다.
Rails 또는 Laravel 선호합니다.
')
Market.create!(created_at: '2026-11-10 15:24:00', updated_at: '2026-11-10 15:24:00', user_id: 27, title: '그누보드 사이트 리뉴얼', content: '
그누보드 5로 된 사이트 디자인 리뉴얼 및 반응형 작업입니다.
퍼블리싱 가능하신 분 구합니다.
')
Market.create!(created_at: '2026-11-11 14:00:00', updated_at: '2026-11-11 14:00:00', user_id: 28, title: 'Rails 개발 가능합니다(프리랜서)', content: '
Rails 경력 7년, 스타트업 MVP 개발 다수 진행했습니다.
견적 문의 주세요.
')
Market.create!(created_at: '2026-11-12 13:36:00', updated_at: '2026-11-12 13:36:00', user_id: 29, title: '사내 그룹웨어 유지보수', content: '
자바(스프링) 기반 사내 그룹웨어 유지보수 6개월 계약입니다.
주 2회 출근, 나머지 재택 가능
')
Market.create!(created_at: '2026-11-13 11:05:00', updated_at: '2026-11-13 11:05:00', user_id: 30, title: '워드프레스 우커머스 커스터마이징', content: '
우커머스 상품 옵션, 배송비 계산 커스터마이징 작업입니다.
')
Market.create!(created_at: '2026-11-14 10:41:00', updated_at: '2026-11-14 10:41:00', user_id: 31, title: 'React Native 앱 개발', content: '
기존 웹 서비스를 앱으로 만들려고 합니다. 안드로이드, iOS 둘다 필요합니다.
API 는 준비되어 있습니다.
')
Market.create!(created_at: '2026-11-15 09:17:00', updated_at: '2026-11-15 09:17:00', user_id: 32, title: '홈페이지 만들어주실분 (소규모)', content: '
작은 카페 홈페이지입니다. 메뉴, 위치, 소개 페이지 정도면 됩니다.
예산 적어서 죄송하지만 연락 부탁드려요.
')
Market.create!(created_at: '2026-11-16 22:31:00', updated_at: '2026-11-16 22:31:00', user_id: 33, title: '크롤링 데이터 수집 프로그램', content: '
공공데이터 사이트에서 정기적으로 데이터를 수집해 엑셀로 저장하는 프로그램입니다.
파이썬 가능하신분
')
Market.create!(created_at: '2026-11-17 21:07:00', updated_at: '2026-11-17 21:07:00', user_id: 34, title: '서버 세팅, 이전 작업 해드립니다', content: '
리눅스 서버 세팅, 호스팅 이전, SSL 적용, 백업 설정 해드립니다.
건당 견적 드립니다.
')
Market.create!(created_at: '2026-11-18 20:43:00', updated_at: '2026-11-18 20:43:00', user_id: 35, title: 'PHP 레거시 코드 PHP8 마이그레이션', content: '
PHP 5.6 으로 된 사이트를 PHP 8 에서 돌아가게 수정하는 작업입니다.
파일 약 300개 정도입니다.
')
Market.create!(created_at: '2026-11-19 17:05:00', updated_at: '2026-11-19 17:05:00', user_id: 36, title: '관리자 페이지 개발', content: '
회원 관리, 통계 대시보드가 있는 관리자 페이지 개발입니다.
기존 DB 는 MySQL 입니다.
')
Market.create!(created_at: '2026-11-20 16:41:00', updated_at: '2026-11-20 16:41:00', user_id: 37, title: '카카오 알림톡 연동', content: '
주문 완료시 카카오 알림톡 발송 기능 연동 작업입니다. 간단한 작업이라 1주일 예상합니다.
')
Market.create!(created_at: '2026-11-21 15:17:00', updated_at: '2026-11-21 15:17:00', user_id: 38, title: '병원 홈페이지 리뉴얼 문의', content: '
지인 병원 홈페이지 리뉴얼 건 있어서 같이 하실 디자이너분 찾습니다.
')
Market.create!(created_at: '2026-11-22 14:53:00', updated_at: '2026-11-22 14:53:00', user_id: 39, title: '엑셀 업무 자동화 웹 프로그램', content: '
매일 엑셀로 하던 재고 관리를 웹으로 바꾸고 싶습니다.
엑셀 업로드, 다운로드 기능 필수입니다.
')
Market.create!(created_at: '2026-11-23 13:29:00', updated_at: '2026-11-23 13:29:00', user_id: 40, title: '스타트업 MVP 개발 합니다', content: '
아이디어만 있으시면 4~8주 안에 MVP 만들어드립니다.
Rails + Hotwire 로 빠르게 개발합니다.
')
Market.create!(created_at: '2026-11-24 11:58:00', updated_at: '2026-11-24 11:58:00', user_id: 1, title: '모바일 웹 성능 개선 작업', content: '
페이지 로딩이 너무 느립니다. 이미지 최적화, 캐시 설정 등 성능 개선 작업 의뢰합니다.
')
Market.create!(created_at: '2026-11-25 10:34:00', updated_at: '2026-11-25 10:34:00', user_id: 2, title: '미디어위키 설치 및 커스터마이징', content: '
사내 위키로 쓸 미디어위키 설치, 스킨 커스터마이징, LDAP 연동 작업입니다.
')
Market.create!(created_at: '2026-11-26 09:10:00', updated_at: '2026-11-26 09:10:00', user_id: 3, title: '예약 시스템 2차 개발', content: '
지난번 개발한 예약 시스템에 결제 기능과 관리자 통계를 추가하려고 합니다.
')
Market.create!(created_at: '2026-11-27 22:24:00', updated_at: '2026-11-27 22:24:00', user_id: 4, title: '노트북 세팅 해주실분', content: '
개발용 노트북 리눅스 설치하고 개발환경 세팅해주실분 구합니다. 출장 가능하신분
')
Market.create!(created_at: '2026-11-28 21:00:00', updated_at: '2026-11-28 21:00:00', user_id: 5, title: '랜딩페이지 퍼블리싱', content: '
피그마 시안 있습니다. 반응형 랜딩페이지 1페이지 퍼블리싱입니다.
')
Market.create!(created_at: '2026-11-29 20:36:00', updated_at: '2026-11-29 20:36:00', user_id: 6, title: 'Rails 코드 리뷰, 멘토링', content: '
레일즈 프로젝트 코드 리뷰와 1:1 멘토링 해드립니다. 시간당 견적
')
Market.create!(created_at: '2026-11-30 17:58:00', updated_at: '2026-11-30 17:58:00', user_id: 7, title: '전자결재 기능 추가 개발', content: '
그룹웨어에 전자결재 기능 추가 개발입니다. 결재선 지정, 반려, 대결 기능 필요합니다.
')
Market.create!(created_at: '2026-12-01 16:34:00', updated_at: '2026-12-01 16:34:00', user_id: 8, title: '코드이그나이터 → 라라벨 전환', content: '
CodeIgniter 3 로 된 프로젝트를 Laravel 로 전환하는 작업입니다. 기간 2개월
')
Market.create!(created_at: '2026-12-02 15:10:00', updated_at: '2026-12-02 15:10:00', user_id: 9, title: '앱 푸시 알림 서버 구축', content: '
FCM 을 이용한 푸시 알림 발송 서버 구축입니다.
')
Market.create!(created_at: '2026-12-03 14:46:00', updated_at: '2026-12-03 14:46:00', user_id: 10, title: '개인 블로그 테마 제작', content: '
지킬(Jekyll) 블로그 테마 제작 의뢰합니다. 심플한 디자인 원합니다.
')
Market.create!(created_at: '2026-12-04 13:22:00', updated_at: '2026-12-04 13:22:00', user_id: 11, title: '공공데이터 API 연동 지도 서비스', content: '
공공데이터 API 와 카카오맵을 연동해서 지도에 표시하는 서비스입니다.
')
Market.create!(created_at: '2026-12-05 11:51:00', updated_at: '2026-12-05 11:51:00', user_id: 12, title: '레거시 Rails 버전 업그레이드', content: '
Rails 4, 5 버전 프로젝트 최신 버전으로 업그레이드 해드립니다. 테스트 코드 작성 포함
')
Market.create!(created_at: '2026-12-06 10:27:00', updated_at: '2026-12-06 10:27:00', user_id: 13, title: '연말 정산 프로그램 수정', content: '
올해 바뀐 세법에 맞게 사내 연말정산 프로그램 수정 작업입니다. 급합니다.
')
Market.create!(created_at: '2026-12-07 09:03:00', updated_at: '2026-12-07 09:03:00', user_id: 14, title: '내년 사이트 유지보수 계약', content: '
내년 1년 유지보수 계약하실 분 구합니다. PHP, 워드프레스 사이트 5개 입니다.
')
