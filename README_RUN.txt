Cách chạy:

1. Cài thư viện:
pip install -r requirements.txt

2. Chạy tất cả suite:
robot -d results tests

3. Chạy từng suite:
robot -d results tests/02_Registration_Test.robot
robot -d results tests/03_Login_Test.robot
robot -d results tests/06_Cart_Test.robot

Cấu trúc:
- tests/: chia từng file test theo page/module
- data/: chia từng file CSV tương ứng với từng suite
- resources/pages/: Page Object/keyword theo từng page
