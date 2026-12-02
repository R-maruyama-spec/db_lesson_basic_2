/*Q1*/
CREATE TABLE departments (
  department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
  );

  /*Q2*/
ALTER TABLE people
ADD department_id INT UNSIGNED NULL AFTER email;

/*Q3-1*/
INSERT INTO departments (name) VALUES ('営業'), ('開発'), ('経理'), ('人事'), ('情報システム');

/*Q3-2*/
INSERT INTO people (name, email, department_id, age, gender)
VALUES
('田中たろう', 'tanaka@example.com', 1, 25, 1),
('佐藤はなこ', 'sato@example.com', 1, 28, 2),
('鈴木ゆうた', 'suzuki@example.com', 1, 32, 1),
('高橋みさき', 'takahashi@example.com', 2, 24, 2),
('伊藤けんた', 'ito@example.com', 2, 35, 1),
('渡辺あやか', 'watanabe@example.com', 2, 27, 2),
('山本りょう', 'yamamoto@example.com', 2, 30, 1),
('中村さくら', 'nakamura@example.com', 3, 26, 2),
('小林だいき', 'kobayashi@example.com', 4, 29, 1),
('加藤まなみ', 'kato@example.com', 5, 23, 2);

/*Q3-3*/
INSERT INTO reports (person_id, content)
VALUES
(9, '今日は営業活動を行い新規顧客との商談を進めました。'),
(10, '午前中は社内会議に参加し午後は営業資料を作成しました。'),
(11, '既存顧客への連絡を行い次回の打ち合わせを調整しました。'),
(12, '開発チームで新しい機能の設計と実装を進めました。'),
(13, '既存システムの不具合を調査して修正作業を行いました。'),
(14, 'プログラムのコードレビューを行い改善点を共有しました。'),
(15, '新機能の仕様書を確認して開発スケジュールを整理しました。'),
(16, '今月の経費データを集計して報告書を作成しました。'),
(17, '採用候補者の書類を確認して面接日程を調整しました。'),
(18, '社内ネットワークの接続状況を確認して設定を見直しました。');

/*Q4*/
UPDATE people SET department_id = 1 WHERE person_id = 1;

UPDATE people SET department_id = 2 WHERE person_id = 2;

UPDATE people SET department_id = 3 WHERE person_id = 3;

UPDATE people SET department_id = 4 WHERE person_id = 6;

UPDATE people SET department_id = 5 WHERE person_id = 8;

/*Q5*/
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;