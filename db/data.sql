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
('Joe', 'Siegel'),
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
('Dan', 'Decarlo'),
('Dan', 'Parent');

SET @marvel_id = (SELECT publisher_id FROM publisher WHERE name = 'Marvel Comics');
SET @stan_lee_id = (SELECT creator_id FROM creator WHERE first_name = 'Stan' AND last_name = 'Lee');
SET @joe_simon_id = (SELECT creator_id FROM creator WHERE first_name = 'Joe' AND last_name = 'Simon');
SET @roy_thomas_id = (SELECT creator_id FROM creator WHERE first_name = 'Roy' AND last_name = 'Thomas');

INSERT INTO characters (
    first_name, last_name, alias, first_app, publisher_id, creator_id
)
VALUES
('Peter', 'Parker', 'Spider-Man', 1962, @marvel_id, @stan_lee_id),
('Tony', 'Stark', 'Iron Man', 1963, @marvel_id, @stan_lee_id),
('Steve', 'Rogers', 'Captian America', 1940, @marvel_id, @joe_simon_id),
('Thor', 'Odinson', 'Thor', 1962, @marvel_id, @stan_lee_id),
('Bruce', 'Banner', 'The Incredible Hulk', 1962, @marvel_id, @stan_lee_id),
('Natasha', 'Romanoff', 'Black Widow', 1964, @marvel_id, @stan_lee_id),
('Logan', '', 'Wolverine', 1974, @marvel_id, @roy_thomas_id),
('Stephen', 'Strange', 'Doctor Strange', 1963, @marvel_id, @stan_lee_id),
('TChalla', '', 'Black Panther', 1966, @marvel_id, @stan_lee_id),
('Matt', 'Murdock', 'Daredevil', 1964, @marvel_id, @stan_lee_id);

