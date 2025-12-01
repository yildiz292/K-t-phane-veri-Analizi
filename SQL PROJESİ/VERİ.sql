DELETE FROM ODUNCALMA; 
DELETE FROM Kitaplar;
DELETE FROM Uyeler;
DELETE FROM Yazarlar;

DBCC CHECKIDENT ('ODUNCALMA', RESEED, 0); 
DBCC CHECKIDENT ('Kitaplar', RESEED, 0); 
DBCC CHECKIDENT ('Uyeler', RESEED, 0); 
DBCC CHECKIDENT ('Yazarlar', RESEED, 0);

INSERT INTO Yazarlar (YazarAd, YazarSoyad) VALUES
('ALBERT', 'CAMUS'),     
('GOORE', 'OVEL'),     
('H.G', 'WELLS'),       
('LEV', 'TOLSTOY'),     
('CHARLES', 'DICENS'),   
('FRANS', 'KAFKA'),      
('STEFEN', 'ZWAENG'),    
('JUES', 'VERNE'),      
('EMILY', 'BRONTE'),     
('AGATHA', 'CHRISTIE');  

INSERT INTO Uyeler (UyelerAD, UyelerSoyad, UyelerEposta) VALUES
('Ayþe', 'Yýlmaz', 'ayse.y@mail.com'),    
('Burak', 'Demir', 'burak.d@mail.com'),    
('Cemre', 'Kaya', 'cemre.k@mail.com'),     
('Deniz', 'Öztürk', 'deniz.o@mail.com'),   
('Efe', 'Þahin', 'efe.s@mail.com');

INSERT INTO Kitaplar (KitapAD, KitapTarihi, YazarID) VALUES
('YABANCI', 1884, 1),            
('1984', 1886, 2),              
('ZAMAN MAKÝNALARI', 2020, 3),   
('ÝNSAN NE ÝLE YAÞAR', 1990, 4), 
('ANNE KARANÝNA', 1880, 5),    
('BÜYÜK UMUTLAR', 1990, 6),  
('DÖNÜÞÜM', 1885, 7),          
('SANTRAÇ', 1935, 8),            
('80 GÜNDE DEVR-Ý ALEM', 1990, 9),
('UÐULTULU TEPELER', 1989, 10);

INSERT INTO ODUNCALMA (KitapID, UyeID, ÖdünçAlmaTarihi, ÝadeTarihi) VALUES
(1, 1, DATEADD(day, -30, GETDATE()), DATEADD(day, -25, GETDATE())), 
(5, 2, DATEADD(day, -15, GETDATE()), NULL), 

(2, 3, GETDATE(), NULL), 

(4, 1, DATEADD(day, -20, GETDATE()), NULL),

(10, 4, DATEADD(month, -1, GETDATE()), DATEADD(day, -20, GETDATE()));