create database luuCuong;
use luuCuong;

-- yc1

create table Games (
game_id varchar(5) primary key,
game_name VARCHAR(100) not null,
genre VARCHAR(50) not null,
developer VARCHAR(100) not null
);

create table Matches (
match_id VARCHAR(5) primary key,
game_id VARCHAR(5) not null,
foreign key (game_id) references Games(game_id),
arena_name VARCHAR(50) not null,
start_time DATETIME not null,
entry_fee DECIMAL(10, 2) not null
);

create table  Players (
player_id varchar(5) primary key,
nickname VARCHAR(100) not null,
email VARCHAR(100) not null UNIQUE ,
rank_level VARCHAR(50) not null
);

create table Registrations (
reg_id int auto_increment primary key,
match_id VARCHAR(5) not null ,
foreign key (match_id) references Matches(match_id),
player_id VARCHAR(5) not null ,
foreign key (player_id) references Players(player_id),
team_name VARCHAR(50) not null ,
`status` VARCHAR(20) not null default 'Pending'
);

-- yc2
 
insert into Games (game_id,game_name, genre, developer) values 
('G01','League of Legends','MOBA','Riot'),
('G02','Valorant','FPS','Riot'),
('G03','DOTA 2','MOBA','Valve'),
('G04','CS2','FPS','Valve');

insert into Matches (match_id,game_id,arena_name,start_time,entry_fee) values 
('S01','G01','Stadium A','2025-11-10 18:00:00',500000.00),
('S02','G02','Studio B','2025-11-10 20:00:00',300000.00),
('S03','G01','Stadium A','2025-11-11 09:00:00',200000.00),
('S04','G04','Online Server','2025-11-12 14:00:00',150000.00);

insert into Players (player_id,nickname,email,rank_level) values 
('P01','Faker','faker@t1.com','Challenger'),
('P02','TenZ','tenz@sentinels.com','Radiant'),
('P03','S1mple','simple@navi.com','Global Elite');

insert into Registrations (reg_id,match_id,player_id,team_name,`status`) values 
(1,'S01','P01','T1','Confirmed'),
(2,'S02','P02','Sentinels','Confirmed'),
(3,'S01','P03','NAVI','Canceled'),
(4,'S04','P01','T1','Confirmed'),
(5,'S03','P02','MixTeam','Pending');

-- sửa, xóa dữ liệu 
-- yc3:
update Matches 
set entry_fee = entry_fee*1.15 
where match_id='S01';

-- yc4:
update Players 
set rank_level =  'Legendary'
where nickname= 'Faker' ;

-- yc5
delete from Registrations
where `status` ='Canceled';

-- yc6
alter table  Matches
add constraint check(entry_fee >0);

-- yc7 
-- đã viết thêm vào bảng
-- đề bài không yêu cầu "sau khi đã tạo bảng"

-- yc8
alter table Players 
add column  nationality 
VARCHAR(50) not null;


-- Truy vấn dữ liệu

-- yc9 
select *
from Games
where genre='MOBA'
;
-- yc10
select nickname,email
from players
where nickname like ('%e%')
;
-- yc11
select match_id, arena_name, start_time
from  Matches
order by start_time desc
;
-- yc12
select * 
from Matches
order by entry_fee asc
limit 3
;
-- yc13
select game_name, genre
from Games
limit 2 offset 1
;
-- yc14
update Matches 
set entry_fee = entry_fee*0.8
where arena_name='Online Server'
;
-- yc15 
update Players 
set nickname = upper(nickname)
;
-- yc16
delete from Matches 
where entry_fee = 0
; 
-- yc17 
select reg_id, nickname, game_name ,team_name 
from Registrations
join Players on Registrations.player_id= Players.player_id
join Matches on Registrations.match_id = Matches.match_id
join Games on Games.game_id = Matches.game_id
where `status` =  'Confirmed'
;
-- yc18 
select game_name, start_time 
from Matches
join Games on Matches.game_id = Games.game_id
;
-- yc22
select nickname , rank_level
from Registrations
join Players on Registrations.player_id= Players.player_id
join Matches on Registrations.match_id = Matches.match_id
join Games on Games.game_id = Matches.game_id
where game_name = 'League of Legends'
;
-- yc23
select * 
from Matches
where start_time like '2025-11%'
