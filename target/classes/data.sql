INSERT IGNORE INTO authors (id, name, country) VALUES
(1,'George Orwell','UK'),
(2,'J.K. Rowling','UK'),
(3,'Leo Tolstoy','Russia'),
(4,'Mark Twain','USA'),
(5,'Fyodor Dostoevsky','Russia'),
(6,'Harper Lee','USA'),
(7,'Ernest Hemingway','USA'),
(8,'Franz Kafka','Czech Republic'),
(9,'Gabriel Garcia Marquez','Colombia'),
(10,'Toni Morrison','USA');

INSERT IGNORE INTO books (id, title, genre, year, author_id) VALUES
(1,'1984','Dystopian',1949,1),
(2,'Animal Farm','Satire',1945,1),
(3,'Harry Potter and the Philosophers Stone','Fantasy',1997,2),
(4,'Harry Potter and the Chamber of Secrets','Fantasy',1998,2),
(5,'War and Peace','Historical Fiction',1869,3),
(6,'Anna Karenina','Romance',1878,3),
(7,'The Adventures of Tom Sawyer','Adventure',1876,4),
(8,'Crime and Punishment','Thriller',1866,5),
(9,'To Kill a Mockingbird','Drama',1960,6),
(10,'The Old Man and the Sea','Literary Fiction',1952,7);
