create table departments (
department_id int(10) unsigned auto_increment primary key,
name varchar(20) not null,
created_at timestamp default current_timestamp,
updated_at timestamp default current_timestamp on update current_timestamp
);

alter table people  add column department_id int(10) unsigned after email;

insert into departments (department_id, name)
values 
(1, '営業'),
(2, '開発'),
(3, '経理'),
(4, '人事'),
(5, '情報システム');

INSERT INTO people (name, email, age, gender)
values
('お父さん', 'papa@gmail.com', 50, 1),
('お母さん', 'mama@gmail.com', 50, 2),
('おとうと', 'bro@gmail.com', 22, 1);



update people set department_id = elt(field(person_id, 1,2,3,4,5,6,7,8,9,10), 1, 1, 1, 2, 2, 2, 2, 3, 4, 5)
where person_id in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10);




INSERT INTO reports (person_id, content)
values
('1', 'ああああああああああ'),
('2', 'アアアアアアアアアア'),
('3', 'いいいいいいいいいい'),
('4', 'あああああああああああ'),
('5', 'アアアアアアアアアアあ'),
('6', 'いいいいいいいいいいあ'),
('7', 'ああああああああああああ'),
('8', 'アアアアアアアアアアああ'),
('9', 'いいいいいいいいいいああ'),
('10', 'いいいいいいいいいいあああ');

select * from people where gender =1 order by age desc;



SELECT
  `name`, `email`, `age`
FROM
  `people`
WHERE
  `department_id` = 1
ORDER BY
  `created_at`

-- peopleテーブルからname,email,ageを、カラム（部署）が営業の人間のみ、レコードを作成日時上り順で取得します。

;


select name from people WHERE gender = 2 and age BETWEEN 20 AND 29 or gender = 1 and age between 40 and 49;

select * from people where department_id = 1 order by age;

SELECT AVG(age) AS average_age FROM people where gender = 2 GROUP BY gender;




SELECT people.name, departments.name, reports.content
FROM people
INNER JOIN reports
ON people.person_id = reports.person_id
INNER JOIN departments
ON departments.department_id = people.department_id
;

select name, 
count(reports.report_id) as report_count
from people 
left join reports
on people.person_id = reports.person_id
group by people.name
having report_count = 0

;


