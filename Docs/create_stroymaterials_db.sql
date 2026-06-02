:setvar DatabaseName "StroyMaterials"

-- Запускайте файл через sqlcmd или через SSMS с включенным SQLCMD Mode.
-- При необходимости измените только значение переменной DatabaseName выше.
IF DB_ID(N'$(DatabaseName)') IS NOT NULL
BEGIN
    ALTER DATABASE [$(DatabaseName)] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [$(DatabaseName)];
END;
GO

CREATE DATABASE [$(DatabaseName)];
GO
USE [$(DatabaseName)];
GO

CREATE TABLE dbo.PickupPoints(
    [Index] int NOT NULL,
    [Address] nvarchar(150) NOT NULL,
    [Id] int IDENTITY(1,1) NOT NULL PRIMARY KEY
);
GO

CREATE TABLE dbo.Products(
    [Article] nvarchar(50) NOT NULL PRIMARY KEY,
    [Name] nvarchar(150) NULL,
    [Unit] nvarchar(50) NULL,
    [Price] nvarchar(50) NULL,
    [Supplier] nvarchar(50) NULL,
    [Manufacturer] nvarchar(50) NULL,
    [Category] nvarchar(50) NULL,
    [Discount] int NULL,
    [Quantity] int NULL,
    [Description] nvarchar(300) NULL,
    [Photo] nvarchar(50) NULL
);
GO

CREATE TABLE dbo.Users(
    [Role] nvarchar(50) NULL,
    [FIO] nvarchar(50) NULL,
    [Login] nvarchar(50) NULL,
    [Password] nvarchar(50) NULL,
    [Id] int IDENTITY(1,1) NOT NULL PRIMARY KEY
);
GO

CREATE TABLE dbo.Orders(
    [Id] int NOT NULL PRIMARY KEY,
    [Articles] nvarchar(100) NOT NULL,
    [StartDay] nvarchar(50) NOT NULL,
    [EndDay] nvarchar(50) NOT NULL,
    [PickupPointAddress] int NOT NULL,
    [UserFIO] nvarchar(50) NOT NULL,
    [EndCode] int NOT NULL,
    [State] nvarchar(50) NOT NULL,
    CONSTRAINT [FK_Orders_PickupPoints] FOREIGN KEY ([PickupPointAddress]) REFERENCES dbo.PickupPoints([Id])
);
GO

SET IDENTITY_INSERT dbo.PickupPoints ON;
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (420151, N'г. Лесной, ул. Вишневая, 32', 1);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (125061, N'г. Лесной, ул. Подгорная, 8', 2);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (630370, N'г. Лесной, ул. Шоссейная, 24', 3);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (400562, N'г. Лесной, ул. Зеленая, 32', 4);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (614510, N'г. Лесной, ул. Маяковского, 47', 5);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (410542, N'г. Лесной, ул. Светлая, 46', 6);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (620839, N'г. Лесной, ул. Цветочная, 8', 7);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (443890, N'г. Лесной, ул. Коммунистическая, 1', 8);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (603379, N'г. Лесной, ул. Спортивная, 46', 9);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (603721, N'г. Лесной, ул. Гоголя, 41', 10);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (410172, N'г. Лесной, ул. Северная, 13', 11);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (614611, N'г. Лесной, ул. Молодежная, 50', 12);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (454311, N'г.Лесной, ул. Новая, 19', 13);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (660007, N'г.Лесной, ул. Октябрьская, 19', 14);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (603036, N'г. Лесной, ул. Садовая, 4', 15);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (394060, N'г.Лесной, ул. Фрунзе, 43', 16);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (410661, N'г. Лесной, ул. Школьная, 50', 17);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (625590, N'г. Лесной, ул. Коммунистическая, 20', 18);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (625683, N'г. Лесной, ул. 8 Марта', 19);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (450983, N'г.Лесной, ул. Комсомольская, 26', 20);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (394782, N'г. Лесной, ул. Чехова, 3', 21);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (603002, N'г. Лесной, ул. Дзержинского, 28', 22);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (450558, N'г. Лесной, ул. Набережная, 30', 23);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (344288, N'г. Лесной, ул. Чехова, 1', 24);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (614164, N'г.Лесной,  ул. Степная, 30', 25);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (394242, N'г. Лесной, ул. Коммунистическая, 43', 26);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (660540, N'г. Лесной, ул. Солнечная, 25', 27);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (125837, N'г. Лесной, ул. Шоссейная, 40', 28);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (125703, N'г. Лесной, ул. Партизанская, 49', 29);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (625283, N'г. Лесной, ул. Победы, 46', 30);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (614753, N'г. Лесной, ул. Полевая, 35', 31);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (426030, N'г. Лесной, ул. Маяковского, 44', 32);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (450375, N'г. Лесной ул. Клубная, 44', 33);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (625560, N'г. Лесной, ул. Некрасова, 12', 34);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (630201, N'г. Лесной, ул. Комсомольская, 17', 35);
INSERT INTO dbo.PickupPoints ([Index], [Address], [Id]) VALUES (190949, N'г. Лесной, ул. Мичурина, 26', 36);
SET IDENTITY_INSERT dbo.PickupPoints OFF;
GO

INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'PMEZMH', N'Цемент', N'шт.', N'440', N'М500', N'М500', N'Общестроительные материалы', 8, 34, N'Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг', N'PMEZMH.jpg');
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'BPV4MM', N'Пленка техническая', N'шт.', N'8', N'Изостронг', N'Изостронг', N'Общестроительные материалы', 8, 2, N'Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м', N'BPV4MM.jpg');
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'JVL42J', N'Пленка техническая', N'шт.', N'13', N'Изостронг', N'Изостронг', N'Общестроительные материалы', 4, 34, N'Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м', N'JVL42J.jpg');
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'F895RB', N'Песок строительный', N'шт.', N'102', N'Knauf', N'Knauf', N'Общестроительные материалы', 6, 7, N'Песок строительный 50 кг', N'F895RB.jpg');
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'3XBOTN', N'Керамзит фракция', N'шт.', N'110', N'MixMaster', N'MixMaster', N'Общестроительные материалы', 5, 21, N'Керамзит фракция 10-20 мм 0,05 куб.м', N'3XBOTN.jpg');
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'3L7RCZ', N'Газобетон', N'шт.', N'7400', N'ЛСР', N'ЛСР', N'Стеновые и фасадные материалы', 2, 20, N'Газобетон ЛСР 100х250х625 мм D400', N'3L7RCZ.jpg');
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'S72AM3', N'Пазогребневая плита ', N'шт.', N'500', N'ВОЛМА', N'ВОЛМА', N'Стеновые и фасадные материалы', 5, 35, N'Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая', N'S72AM3.jpg');
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'2G3280', N'Угол наружный', N'шт.', N'795', N'Vinylon', N'Vinylon', N'Стеновые и фасадные материалы', 9, 20, N'Угол наружный Vinylon 3050 мм серо-голубой', N'2G3280.jpg');
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'MIO8YV', N'Кирпич', N'шт.', N'30', N'ВОЛМА', N'ВОЛМА', N'Стеновые и фасадные материалы', 9, 31, N'Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF', N'MIO8YV.jpg');
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'UER2QD', N'Скоба для пазогребневой плиты', N'шт.', N'25', N'Knauf', N'Knauf', N'Стеновые и фасадные материалы', 8, 27, N'Скоба для пазогребневой плиты Knauf С1 120х100 мм', N'UER2QD.jpg');
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'ZR70B4', N'Кирпич', N'шт.', N'16', N'Павловский завод ', N'Павловский завод ', N'Стеновые и фасадные материалы', 3, 0, N'Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'LPDDM4', N'Штукатурка гипсовая', N'шт.', N'500', N'Knauf', N'Knauf', N'Сухие строительные смеси и гидроизоляция', 6, 38, N'Штукатурка гипсовая Knauf Ротбанд 30 кг', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'LQ48MW', N'Штукатурка гипсовая', N'шт.', N'462', N'Weber', N'Weber', N'Сухие строительные смеси и гидроизоляция', 6, 33, N'Штукатурка гипсовая Knauf МП-75 машинная 30 кг', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'O43COU', N'Шпаклевка', N'шт.', N'750', N'ВОЛМА', N'ВОЛМА', N'Сухие строительные смеси и гидроизоляция', 1, 16, N'Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'M26EXW', N'Клей для плитки, керамогранита и камня', N'шт.', N'340', N'Knauf', N'Knauf', N'Сухие строительные смеси и гидроизоляция', 8, 0, N'Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'K0YACK', N'Смесь цементно-песчаная', N'шт.', N'160', N'MixMaster', N'MixMaster', N'Сухие строительные смеси и гидроизоляция', 8, 19, N'Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'ASPXSG', N'Ровнитель', N'шт.', N'711', N'Weber', N'Weber', N'Сухие строительные смеси и гидроизоляция', 10, 20, N'Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'ZKQ5FF', N'Лезвие для ножа ', N'шт.', N'65', N'Hesler', N'Hesler', N'Ручной инструмент', 6, 6, N'Лезвие для ножа Hesler 18 мм прямое (10 шт.)', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'4WZEOT', N'Лезвие для ножа ', N'шт.', N'110', N'Armero', N'Armero', N'Ручной инструмент', 6, 17, N'Лезвие для ножа Armero 18 мм прямое (10 шт.)', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'4JR1HN', N'Шпатель', N'шт.', N'26', N'Hesler', N'Hesler', N'Ручной инструмент', 6, 7, N'Шпатель малярный 100 мм с пластиковой ручкой', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'Z3XFSP', N'Нож строительный ', N'шт.', N'63', N'Hesler', N'Hesler', N'Ручной инструмент', 8, 5, N'Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'I6MH89', N'Валик', N'шт.', N'326', N'Wenzo Roma', N'Wenzo Roma', N'Ручной инструмент', 12, 3, N'Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'83M5ME', N'Кисть', N'шт.', N'122', N'Armero', N'Armero', N'Ручной инструмент', 9, 26, N'Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'61PGH3', N'Очки защитные', N'шт.', N'184', N'KILIMGRIN', N'KILIMGRIN', N'Защита лица, глаз, головы', 6, 25, N'Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'GN6ICZ', N'Каска защитная ', N'шт.', N'154', N'Исток', N'Исток', N'Защита лица, глаз, головы', 15, 8, N'Каска защитная Исток (КАС001О) оранжевая', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'Z3LO0U', N'Очки защитные ', N'шт.', N'228', N'RUIZ', N'RUIZ', N'Защита лица, глаз, головы', 9, 11, N'Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'QHNOKR', N'Маска защитная', N'шт.', N'251', N'Исток', N'Исток', N'Защита лица, глаз, головы', 2, 22, N'Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'EQ6RKO', N'Подшлемник', N'шт.', N'36', N'Husqvarna', N'Husqvarna', N'Защита лица, глаз, головы', 17, 22, N'Подшлемник для каски одноразовый', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'81F1WG', N'Каска защитная', N'шт.', N'1500', N'Delta', N'Delta', N'Защита лица, глаз, головы', 2, 13, N'Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая', NULL);
INSERT INTO dbo.Products ([Article], [Name], [Unit], [Price], [Supplier], [Manufacturer], [Category], [Discount], [Quantity], [Description], [Photo]) VALUES (N'0YGHZ7', N'Очки защитные ', N'шт.', N'700', N'Husqvarna', N'Husqvarna', N'Защита лица, глаз, головы', 9, 36, N'Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами', NULL);
GO

SET IDENTITY_INSERT dbo.Users ON;
INSERT INTO dbo.Users ([Role], [FIO], [Login], [Password], [Id]) VALUES (N'Администратор', N'Ворсин Петр Евгеньевич', N'94d5ous@gmail.com', N'uzWC67', 1);
INSERT INTO dbo.Users ([Role], [FIO], [Login], [Password], [Id]) VALUES (N'Администратор', N'Старикова Елена Павловна', N'uth4iz@mail.com', N'2L6KZG', 2);
INSERT INTO dbo.Users ([Role], [FIO], [Login], [Password], [Id]) VALUES (N'Администратор', N'Одинцов Серафим Артёмович', N'yzls62@outlook.com', N'JlFRCZ', 3);
INSERT INTO dbo.Users ([Role], [FIO], [Login], [Password], [Id]) VALUES (N'Менеджер', N'Степанов Михаил Артёмович', N'1diph5e@tutanota.com', N'8ntwUp', 4);
INSERT INTO dbo.Users ([Role], [FIO], [Login], [Password], [Id]) VALUES (N'Менеджер', N'Ворсин Петр Евгеньевич', N'tjde7c@yahoo.com', N'YOyhfR', 5);
INSERT INTO dbo.Users ([Role], [FIO], [Login], [Password], [Id]) VALUES (N'Менеджер', N'Старикова Елена Павловна', N'wpmrc3do@tutanota.com', N'RSbvHv', 6);
INSERT INTO dbo.Users ([Role], [FIO], [Login], [Password], [Id]) VALUES (N'Авторизированный клиент', N'Михайлюк Анна Вячеславовна', N'5d4zbu@tutanota.com', N'rwVDh9', 7);
INSERT INTO dbo.Users ([Role], [FIO], [Login], [Password], [Id]) VALUES (N'Авторизированный клиент', N'Ситдикова Елена Анатольевна', N'ptec8ym@yahoo.com', N'LdNyos', 8);
INSERT INTO dbo.Users ([Role], [FIO], [Login], [Password], [Id]) VALUES (N'Авторизированный клиент', N'Никифорова Весения Николаевна', N'1qz4kw@mail.com', N'gynQMT', 9);
INSERT INTO dbo.Users ([Role], [FIO], [Login], [Password], [Id]) VALUES (N'Авторизированный клиент', N'Сазонов Руслан Германович', N'4np6se@mail.com', N'AtnDjr', 10);
SET IDENTITY_INSERT dbo.Users OFF;
GO

INSERT INTO dbo.Orders ([Id], [Articles], [StartDay], [EndDay], [PickupPointAddress], [UserFIO], [EndCode], [State]) VALUES (1, N'PMEZMH, 2, BPV4MM, 2', N'27.02.2025', N'20.04.2025', 1, N'Михайлюк Анна Вячеславовна', 901, N'Завершен');
INSERT INTO dbo.Orders ([Id], [Articles], [StartDay], [EndDay], [PickupPointAddress], [UserFIO], [EndCode], [State]) VALUES (2, N'JVL42J, 1, F895RB, 1', N'28.09.2024', N'21.04.2025', 11, N'Ситдикова Елена Анатольевна', 902, N'Завершен');
INSERT INTO dbo.Orders ([Id], [Articles], [StartDay], [EndDay], [PickupPointAddress], [UserFIO], [EndCode], [State]) VALUES (3, N'3XBOTN, 10, 3L7RCZ, 10', N'21.03.2025', N'22.04.2025', 2, N'Никифорова Весения Николаевна', 903, N'Завершен');
INSERT INTO dbo.Orders ([Id], [Articles], [StartDay], [EndDay], [PickupPointAddress], [UserFIO], [EndCode], [State]) VALUES (4, N'S72AM3, 5, 2G3280, 4', N'20.02.2025', N'23.04.2025', 11, N'Сазонов Руслан Германович', 904, N'Завершен');
INSERT INTO dbo.Orders ([Id], [Articles], [StartDay], [EndDay], [PickupPointAddress], [UserFIO], [EndCode], [State]) VALUES (5, N'MIO8YV, 2, UER2QD, 2', N'17.03.2025', N'24.04.2025', 2, N'Михайлюк Анна Вячеславовна', 905, N'Завершен');
INSERT INTO dbo.Orders ([Id], [Articles], [StartDay], [EndDay], [PickupPointAddress], [UserFIO], [EndCode], [State]) VALUES (6, N'ZR70B4, 1, LPDDM4, 1', N'01.03.2025', N'25.04.2025', 15, N'Ситдикова Елена Анатольевна', 906, N'Завершен');
INSERT INTO dbo.Orders ([Id], [Articles], [StartDay], [EndDay], [PickupPointAddress], [UserFIO], [EndCode], [State]) VALUES (7, N'LQ48MW, 10, O43COU8, 10', N'30.02.2025', N'26.04.2025', 3, N'Никифорова Весения Николаевна', 907, N'Завершен');
INSERT INTO dbo.Orders ([Id], [Articles], [StartDay], [EndDay], [PickupPointAddress], [UserFIO], [EndCode], [State]) VALUES (8, N'M26EXW, 5, K0YACK, 4', N'31.03.2025', N'27.04.2025', 19, N'Сазонов Руслан Германович', 908, N'Новый ');
INSERT INTO dbo.Orders ([Id], [Articles], [StartDay], [EndDay], [PickupPointAddress], [UserFIO], [EndCode], [State]) VALUES (9, N'ASPXSG, 5, ZKQ5FF, 1', N'02.04.2025', N'28.04.2025', 5, N'Никифорова Весения Николаевна', 909, N'Новый ');
INSERT INTO dbo.Orders ([Id], [Articles], [StartDay], [EndDay], [PickupPointAddress], [UserFIO], [EndCode], [State]) VALUES (10, N'4WZEOT, 5, 4JR1HN, 5', N'03.04.2025', N'29.04.2025', 19, N'Сазонов Руслан Германович', 910, N'Новый ');
GO
