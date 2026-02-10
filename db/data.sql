INSERT INTO user (username, address, city, state, zip, avi)
VALUES 
('M0NGER', '123 State Street', 'Jackson', 'MS', '39202', 'avatar1.jpeg'),
('MarvelG1rl', '789 Main Street', 'Dallas', 'TX', '78945', 'avatar2.jpeg'),
('DCGuy5', '456 North Street', 'Gotham', 'NY', '456123', 'avatar3.png');

INSERT INTO publisher (name)
VALUES
('Marvel Comics'),
('DC Comics'),
('Image Comics'),
('Dark Horse Comics'),
('Mirage Comics'),
('Dynamite Comics'),
('Archie Comics');

INSERT INTO creator (first_name, last_name)
VALUES
('Stan', 'Lee'),
('Steve', 'Ditko'),
('Larry', 'Lieber'),
('Don', 'Heck'),
('Jack', 'Kirby'),
('Joe', 'Simon'),
('Don', 'Rico'),
('Bill', 'Everett'),
('Roy', 'Thomas'),
('Len', 'Wein'),
('John', 'Romita Sr.'),
('Jerry', 'Siegel'),
('Joe', 'Shuster'),
('Bob', 'Kane'),
('Bill', 'Finger'),
('William', 'Moulton Marston'),
('H.G.', 'Peter'),
('Robert', 'Kanigher'),
('Carmine', 'Infantino'),
('John', 'Broome'),
('Gil', 'Kane'),
('Mort', 'Weisinger'),
('Paul', 'Norris'),
('Marc', 'Wolfman'),
('George', 'Perez'),
('Joseph', 'Samachson'),
('Joe', 'Certa'),
('Paul', 'Dini'),
('Bruce', 'Timm'),
('C.C.', 'Beck'),
('Bill', 'Parker'),
('Todd', 'Mcfarlane'),
('Erik', 'Larsen'),
('Robert', 'Kirkman'),
('Cory', 'Walker'),
('Marv', 'Silvestri'),
('David', 'Wohl'),
('Brian', 'Haberlin'),
('Michael', 'Turner'),
('Jim', 'Valentino'),
('Neil', 'Gaiman'),
('Sam', 'Kieth'),
('Rob', 'Liefeld'),
('Paul', 'Grist'),
('Mike', 'Mignola'),
('Mike', 'Richardson'),
('Doug', 'Mahnke'),
('John', 'Arcudi'),
('Frank', 'Miller'),
('Paul', 'Chadwick'),
('Jeff', 'Lemire'),
('Dean', 'Ormston'),
('Eric', 'Luke'),
('Adam', 'Hughes'),
('Steven', 'Grant'),
('Robert E.', 'Howard'),
('Kevin', 'Eastman'),
('Peter', 'Laird'),
('Barry', 'Windsor-Smith'),
('Forrest J', 'Ackerman'),
('Trina', 'Robbins'),
('Walter B.', 'Gibson'),
('Johnston', 'McCulley'),
('George W.', 'Trendle'),
('Fran', 'Striker'),
('Edgar Rice', 'Burroughs'),
('Alex', 'Raymond'),
('Bob', 'Montana'),
('John L.', 'Goldwater'),
('George', 'Gladir'),
('Dan', 'DeCarlo'),
('Dan', 'Parent');

INSERT INTO character (
    first_name, last_name, alias, first_app, publisher_id, creator_id
)
VALUES
--Spider-Man 
('Peter', 'Parker', 'Spider-Man', 1962,
(SELECT publisher_id FROM publisher WHERE name = 'Marvel Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Stan' AND last_name = 'Lee')
),
--Iron Man
('Tony', 'Stark', 'Iron Man', 1963,
(SELECT publisher_id FROM publisher WHERE name = 'Marvel Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Stan' AND last_name = 'Lee')
),
--Captain America
('Steve', 'Rogers', 'Captain America', 1940,
(SELECT publisher_id FROM publisher WHERE name = 'Marvel Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Joe' AND last_name = 'Simon')
),
--Thor
('Thor', 'Odinson', 'Thor', 1962,
(SELECT publisher_id FROM publisher WHERE name = 'Marvel Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Stan' AND last_name = 'Lee')
),
--Hulk
('Bruce', 'Banner', 'The Incredible Hulk', 1962,
(SELECT publisher_id FROM publisher WHERE name = 'Marvel Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Stan' AND last_name = 'Lee')
),
--Black Widow
('Natasha', 'Romanoff', 'Black Widow', 1964,
(SELECT publisher_id FROM publisher WHERE name = 'Marvel Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Stan' AND last_name = 'Lee')
),
--Wolverine
('Logan', '', 'Wolverine', 1974,
(SELECT publisher_id FROM publisher WHERE name = 'Marvel Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Roy' AND last_name = 'Thomas')
),
--Doctor Strange
('Stephen', 'Strange', 'Doctor Strange', 1963,
(SELECT publisher_id FROM publisher WHERE name = 'Marvel Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Stan' AND last_name = 'Lee')
),
--Black Panther
('TChalla', '', 'Black Panther', 1966,
(SELECT publisher_id FROM publisher WHERE name = 'Marvel Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Stan' AND last_name = 'Lee')
),
--Daredevil
('Matt', 'Murdock', 'Daredevil', 1964,
(SELECT publisher_id FROM publisher WHERE name = 'Marvel Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Stan' AND last_name = 'Lee')
),
--Superman
('Clark', 'Kent', 'Superman', 1938,
(SELECT publisher_id FROM publisher WHERE name = 'DC Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Jerry' AND last_name = 'Siegel')
),
--Batman
('Bruce', 'Wayne', 'Batman', 1939,
(SELECT publisher_id FROM publisher WHERE name = 'DC Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'Bob' AND last_name = 'Kane')
),
--Woner Woman
('Diana', 'Prince', 'Wonder Woman', 1941,
(SELECT publisher_id FROM publisher WHERE name = 'DC Comics'),
(SELECT creator_id FROM creator WHERE first_name = 'William' AND last_name = 'Moulton Marston')
),
