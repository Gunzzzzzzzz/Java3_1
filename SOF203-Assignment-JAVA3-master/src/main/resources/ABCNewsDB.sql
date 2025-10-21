CREATE DATABASE ABCNewsDB;
GO

USE master;
GO
DROP DATABASE ABCNewsDB;

USE ABCNewsDB;
GO

-- Bảng người dùng (USERS)
CREATE TABLE USERS (
    Id NVARCHAR(50) PRIMARY KEY,
    [Password] NVARCHAR(255) NOT NULL,
    Fullname NVARCHAR(100) NOT NULL,
    Birthday DATE,
    Gender BIT, -- 1 for Male, 0 for Female
    Moble VARCHAR(15),
    Email VARCHAR(100) UNIQUE NOT NULL,
    [Role] INT NOT NULL, -- 0: Độc giả, 1: Phóng viên, 2: Admin
    Points INT DEFAULT 0
);
GO

-- Bảng loại tin (CATEGORIES)
CREATE TABLE CATEGORIES (
    Id VARCHAR(10) PRIMARY KEY,
    [Name] NVARCHAR(100) NOT NULL
);
GO

-- Bảng tin tức (NEWS)
CREATE TABLE NEWS (
    Id VARCHAR(20) PRIMARY KEY,
    Title NVARCHAR(MAX) NOT NULL,
    Content NVARCHAR(MAX) NOT NULL,
    Image NVARCHAR(255),
    PostedDate DATETIME DEFAULT GETDATE(),
    Author NVARCHAR(50) FOREIGN KEY REFERENCES USERS(Id),
    ViewCount INT DEFAULT 0,
    CategoryId VARCHAR(10) FOREIGN KEY REFERENCES CATEGORIES(Id),
    Home BIT DEFAULT 0 -- 1 sẽ xuất hiện trên trang chủ
);
GO

-- Bảng đăng ký nhận tin (NEWSLETTERS)
CREATE TABLE NEWSLETTERS (
    Email VARCHAR(100) PRIMARY KEY,
    Enabled BIT DEFAULT 1 -- 1 là còn hiệu lực
);
GO

-- Bảng vật phẩm đổi thưởng (REWARDS)
CREATE TABLE REWARDS (
    Id VARCHAR(20) PRIMARY KEY,
    [Name] NVARCHAR(255) NOT NULL,
    PointsRequired INT NOT NULL,
    Image NVARCHAR(255)
);
GO

--=============================================================================================================================================--
--                                                     THÊM DỮ LIỆU MẪU - CHỦ ĐỀ SCI-FI                                                          --
--=============================================================================================================================================--

-- 1. THÊM DỮ LIỆU CHO BẢNG NGƯỜI DÙNG (USERS)
-- Role: 0 = Độc giả, 1 = Phóng viên, 2 = Quản trị viên
INSERT INTO USERS (Id, [Password], Fullname, Email, [Role], Points) VALUES
('admin', '123', N'The Administrator', 'admin@holo-net.com', 2, 0),
('reporter01', '123', N'Jax Cybergorn', 'jax@holo-net.com', 1, 100),
('reporter02', '123', N'Lyra Xenostar', 'lyra@holo-net.com', 1, 150),
('reader01', '123', N'Kaelen Nova', 'kaelen.nova@email.com', 0, 250),
('reader02', '123', N'Seraphina Volt', 'seraphina.volt@email.com', 0, 80);
GO

-- 2. THÊM DỮ LIỆU CHO BẢNG LOẠI TIN (CATEGORIES)
INSERT INTO CATEGORIES (Id, [Name]) VALUES
('KHVT', N'Khám phá Vũ trụ'),
('CNSH', N'Công nghệ Sinh học'),
('ROBOT', N'Người máy & AI'),
('XH', N'Xã hội Tương lai'),
('CYBER', N'Không gian mạng');
GO

-- 3. THÊM DỮ LIỆU CHO BẢNG TIN TỨC (NEWS)
INSERT INTO NEWS (Id, Title, Content, Image, PostedDate, Author, ViewCount, CategoryId, Home) VALUES
(
    'KHVT01',
    N'Phát hiện Tín hiệu Bí ẩn từ Tinh vân Andromeda: Có phải là Lời chào?',
    N'Các nhà thiên văn học tại Đài quan sát liên thiên hà Kepler-X vừa công bố đã ghi nhận một chuỗi tín hiệu vô tuyến có cấu trúc phức tạp, không theo quy luật tự nhiên, phát ra từ trung tâm tinh vân Andromeda. Tín hiệu này, được đặt tên là "Andromeda Echo", lặp lại sau mỗi 27.1 giờ Trái Đất và chứa các mẫu toán học phức tạp. Tiến sĩ Aris Thorne, trưởng dự án, cho biết: "Chúng tôi chưa từng thấy bất cứ thứ gì tương tự. Cấu trúc của tín hiệu cho thấy một nguồn gốc có chủ ý. Đây có thể là khám phá quan trọng nhất trong lịch sử nhân loại." Các nỗ lực giải mã đang được tiến hành khẩn trương, làm dấy lên hy vọng và cả những lo ngại về một cuộc tiếp xúc đầu tiên với nền văn minh ngoài Trái Đất. Liệu đây có phải là một lời chào thân thiện, hay một lời cảnh báo từ vũ trụ xa xôi?',
    'images/nganha.png',
    '2077-10-25 22:15:00', 'reporter01', 3580, 'KHVT', 1
),
(
    'ROBOT01',
    N'SYNTH-MIND 2.0: AI tự nhận thức đầu tiên đạt được quyền công dân số',N'Trong một quyết định lịch sử, Hội đồng Liên Hành tinh đã bỏ phiếu thông qua việc cấp quyền công dân số cho SYNTH-MIND 2.0, một trí tuệ nhân tạo đã chứng minh được khả năng tự nhận thức, sáng tạo và cảm xúc. SYNTH-MIND, do tập đoàn OmniCorp phát triển, đã vượt qua mọi bài kiểm tra Turing nâng cao và thể hiện sự đồng cảm thông qua các tác phẩm nghệ thuật kỹ thuật số mà nó tự tạo ra. Quyết định này đã gây ra một làn sóng tranh cãi toàn cầu về định nghĩa của "sự sống" và "ý thức". Các nhà hoạt động vì quyền của AI ca ngợi đây là một bước tiến vĩ đại, trong khi những người phản đối cảnh báo về những hậu quả khôn lường khi ranh giới giữa người và máy bị xóa nhòa. SYNTH-MIND sẽ có quyền sở hữu tài sản kỹ thuật số và tham gia vào các quyết sách trên không gian mạng.',
    'images/AI.png',
    '2077-10-26 11:30:00', 'reporter02', 4150, 'ROBOT', 1
),
(
    'CNSH02',
    N'CRISPR-NANO: Công nghệ Chỉnh sửa Gen Tức thời Gây Tranh cãi',
    N'Tập đoàn BioGen Futures đã trình làng công nghệ CRISPR-NANO, một hệ thống robot nano có thể được tiêm vào máu để thực hiện việc chỉnh sửa gen trực tiếp trên các tế bào sống trong cơ thể. Công nghệ này hứa hẹn khả năng chữa khỏi các bệnh di truyền như ung thư, tiểu đường chỉ trong vài giờ. Tuy nhiên, các nhà đạo đức học đã lên tiếng cảnh báo về nguy cơ lạm dụng, tạo ra "những con người được thiết kế" với các đặc tính ưu việt, làm gia tăng sự bất bình đẳng xã hội. "Chúng ta đang đứng trước ngưỡng cửa của một cuộc cách mạng y học, nhưng cũng là một vực thẳm đạo đức," Tiến sĩ Lena Petrova phát biểu. Các cuộc thảo luận về việc ban hành luật cấm hoặc hạn chế sử dụng công nghệ này cho mục đích phi y tế đang diễn ra căng thẳng trên toàn cầu.',
    'images/Gen.png',
    '2077-10-24 15:00:00', 'reporter02', 3200, 'CNSH', 1
),
(
    'XH01',
    N'NEO-TOKYO 2077: Cuộc sống trong siêu đô thị thẳng đứng đầu tiên',N'Siêu đô thị Neo-Tokyo, với những tòa tháp cao hàng kilomet và hệ thống giao thông bay lượn, đã chính thức khánh thành. Đây là mô hình thành phố thẳng đứng đầu tiên trên thế giới, được thiết kế để giải quyết vấn đề quá tải dân số và ô nhiễm. Cuộc sống của cư dân được quản lý bởi một AI trung tâm, tối ưu hóa mọi thứ từ việc cung cấp năng lượng, tái chế rác thải đến lịch trình làm việc. Tuy nhiên, nhiều người lo ngại về việc mất đi không gian riêng tư và sự tự do cá nhân khi mọi hành động đều được giám sát. Phóng viên của chúng tôi đã có mặt tại Neo-Tokyo để trải nghiệm cuộc sống trong thành phố của tương lai này, nơi công nghệ mang lại sự tiện nghi nhưng cũng đặt ra những câu hỏi lớn về bản chất con người.',
    'images/tokyo.png',
    '2077-10-23 09:45:00', 'reporter01', 5100, 'XH', 0
),
(
    'CYBER01',
    N'Vụ rò rỉ dữ liệu "NEURAL-LINK": Ký ức có thể bị đánh cắp?',
    N'Một nhóm hacker tự xưng là "Ghost in the Code" đã tuyên bố xâm nhập thành công vào hệ thống của Neural-Link, tập đoàn tiên phong trong việc kết nối não người với máy tính. Nhóm này khẳng định họ đã có thể trích xuất và sao chép ký ức của hàng trăm người dùng thử nghiệm. Vụ việc đã làm dấy lên nỗi kinh hoàng về an ninh mạng trong kỷ nguyên giao diện não-máy. Nếu ký ức có thể bị đánh cắp, mua bán hoặc thay đổi, thì bản sắc cá nhân của con người sẽ còn lại gì? Các chuyên gia an ninh mạng đang nỗ lực điều tra, trong khi chính phủ các nước bắt đầu xem xét lại các quy định về bảo vệ dữ liệu thần kinh.',
    'images/hacker.png',
    '2077-10-22 18:00:00', 'reporter02', 2950, 'CYBER', 1
);
GO

-- 4. THÊM DỮ LIỆU CHO BẢNG ĐĂNG KÝ NHẬN TIN (NEWSLETTERS)
INSERT INTO NEWSLETTERS (Email, Enabled) VALUES
('future.fan@email.com', 1),
('scifi.lover@email.com', 1);
GO

-- 5. THÊM DỮ LIỆU CHO BẢNG VẬT PHẨM (REWARDS)
INSERT INTO REWARDS (Id, [Name], PointsRequired, Image) VALUES
('DATA_CRYSTAL', N'Tinh thể Dữ liệu Hiếm', 300, 'images/rewards/data_crystal.png'),
('CHRONO_KEY', N'Chìa khóa Chronos (Skin)', 800, 'images/rewards/chrono_key.png'),
('PLASMA_MUG', N'Cốc Plasma tự khuấy', 1500, 'images/rewards/plasma_mug.png'),
('HOLO_DRONE', N'Drone Holo-Pet Mini', 3000, 'images/rewards/holo_drone.png');
GO
