# 🎮 Video Game Sales Analysis & Hit Prediction

## 1. Tổng quan dự án

Dự án này phân tích dữ liệu doanh số game toàn cầu nhằm trả lời hai câu hỏi chính:

1. Những yếu tố nào ảnh hưởng đến doanh số của một tựa game?
2. Làm thế nào để dự đoán khả năng một game đạt mức **Hit** (doanh số ≥ 1 triệu bản)?

Dự án bao gồm 3 phần chính:

- **Exploratory Data Analysis (EDA) & Visualization**: Phân tích thị phần thể loại, tương quan doanh số theo khu vực, hiệu suất theo nền tảng và mức độ biến động doanh số.
- **SQL Business Analysis**: Sử dụng SQL để phân tích hiệu suất cross-platform, xếp hạng top game và đánh giá portfolio của các nhà phát hành.
- **Machine Learning**: Xây dựng mô hình **Random Forest** để dự đoán khả năng một game đạt mức Hit dựa trên các đặc trưng như thể loại, nhà phát hành, nền tảng và mức độ hype trước ra mắt.

## 📊 Key Insights
![image alt](https://github.com/NTThanh0405/PS4_videogame/blob/33fc87b0c0dc5f91b5ee14a3763e843f81dc69f6/image/top%2010%20game.png)
### Hình 1. Phân tích Thị phần & Nhóm Thể loại Chủ lực

#### 🏆 Top 3 Genres – Nhóm thể loại thống trị

- **Action:** Dẫn đầu với khoảng **1,2 tỷ bản**, chiếm **~23,3%** tổng doanh số toàn cầu.
- **Shooter:** Đứng thứ hai với khoảng **815 triệu bản**, chiếm **~15,8%**.
- **Sports:** Đứng thứ ba với khoảng **720 triệu bản**, chiếm **~14,0%**.

**Key Insight:**  
Ba thể loại **Action, Shooter và Sports** chiếm khoảng **53,1% tổng doanh số**, cho thấy đây là những phân khúc có quy mô thị trường lớn và đóng vai trò quan trọng trong doanh thu của ngành game.

#### 📌 Mid-Tier Genres – Nhóm thể loại tầm trung

- **Role-Playing (RPG):** Khoảng **500 triệu bản (~9,7%)**.
- **Racing, Misc và Platform:** Dao động khoảng **380–440 triệu bản**, tương đương **7–8%** mỗi thể loại.
- **Fighting và Simulation:** Khoảng **200–250 triệu bản**, tương đương **3,8–4,8%**.

**Key Insight:**  
RPG và Racing có quy mô thị trường đáng kể, đồng thời có tiềm năng phát triển các thương hiệu và franchise dài hạn.

#### 📌 Long-Tail / Niche Genres

**Adventure, Puzzle và Strategy** có tổng doanh số thấp hơn đáng kể so với các nhóm thể loại chủ lực.

**Key Insight:**  
Các thể loại này có quy mô thị trường nhỏ hơn nhưng vẫn có tiềm năng trong các phân khúc **niche market**, đặc biệt khi được phát triển với ngân sách phù hợp và nhắm đúng nhóm khách hàng.

#### 💡 Commercial Takeaway

- Ưu tiên nghiên cứu các thể loại có **quy mô thị trường lớn** như Action, Shooter và Sports.
- Có thể kết hợp nhiều genre như **Action-RPG** hoặc **Action-Shooter** để mở rộng tập khách hàng.
- Nên đánh giá thêm **Average Sales, Volatility và Platform Performance** thay vì chỉ dựa vào Total Sales.


---
![image alt](https://github.com/NTThanh0405/PS4_videogame/blob/33fc87b0c0dc5f91b5ee14a3763e843f81dc69f6/image/top%2010%20game.png)
### Hình 2. Phân tích Tương quan Doanh số Bắc Mỹ & Châu Âu

#### 📈 Overall Pattern

Biểu đồ cho thấy **mối tương quan thuận** giữa doanh số tại Bắc Mỹ (**NA Sales**) và Châu Âu (**EU Sales**). Nhìn chung, những tựa game có doanh số cao tại Bắc Mỹ cũng có xu hướng đạt doanh số tốt tại Châu Âu.

#### 🌎 NA Market Bias

Phần lớn các điểm dữ liệu nằm phía trên đường phân giác, cho thấy **NA Sales thường cao hơn EU Sales** đối với nhiều tựa game trong dataset.

Điều này cho thấy sự khác biệt về quy mô tiêu thụ giữa hai thị trường, đặc biệt đối với các tựa game trên console.

#### 💻 PC – Một trường hợp đáng chú ý

**The Sims 3 trên PC** là một điểm lệch đáng chú ý khi doanh số tại Châu Âu cao hơn đáng kể so với Bắc Mỹ.

**Key Insight:**  
Hiệu suất game phụ thuộc không chỉ vào sản phẩm mà còn vào **Region và Platform**. PC có thể có hành vi tiêu dùng khác biệt so với console giữa các khu vực.


---
<p align="center">
  <img src="https://github.com/NTThanh0405/PS4_videogame/blob/94aee600b9a72b0b0d204c2327c563c1e56f4644/image/scatter%20plot.png" width="48%">
  <img src="https://github.com/NTThanh0405/PS4_videogame/blob/94aee600b9a72b0b0d204c2327c563c1e56f4644/image/bar%20plot.png" width="48%">
</p>

### Hình 3. Phân tích Doanh số Trung bình & Độ biến động theo Genre

#### 📊 Error Bars & Sales Volatility

Các thể loại **Misc, Platform và Puzzle** có thanh sai số tương đối lớn, cho thấy doanh số giữa các tựa game trong cùng thể loại có mức độ phân tán cao.

**Key Insight:**  
Doanh số của một số genre có thể bị ảnh hưởng mạnh bởi một số **hit titles**, trong khi phần lớn các tựa game còn lại có doanh số thấp hơn đáng kể.

#### 📌 Stable Genres

**Action, Shooter, Sports và Strategy** có mức độ biến động tương đối thấp hơn.

Action có tổng doanh số lớn nhất nhưng doanh số trung bình mỗi game không vượt trội tương ứng. Điều này có thể được giải thích một phần bởi **số lượng tựa game Action rất lớn**, khiến tổng doanh số cao nhưng được phân bổ trên nhiều sản phẩm.

#### ⚖️ Total Sales vs. Average Sales

> **Total Sales không nhất thiết phản ánh hiệu quả của từng sản phẩm.**

Action có tổng doanh số cao nhất, nhưng **Shooter** có doanh số trung bình mỗi game cao hơn, cho thấy sự khác biệt giữa **Market Size** và **Product-level Performance**.

**Commercial Takeaway:**  
Khi lựa chọn genre để đầu tư, nên kết hợp:

**Total Sales + Average Sales + Standard Deviation**

thay vì chỉ sử dụng tổng doanh số.


---
![image alt](https://github.com/NTThanh0405/PS4_videogame/blob/7b216f3515bb583d2a0dfa7c286fa567c5b16d1c/image/violin%20plot.png)

### Hình 4. Phân tích Phân phối Doanh số theo Platform – Violin Plot

#### 🎯 Hit-Driven Market

Phân phối doanh số cho thấy thị trường game có đặc điểm **hit-driven**: một số lượng nhỏ tựa game đạt doanh số rất cao, trong khi phần lớn sản phẩm tập trung ở mức doanh số thấp hơn.

**Key Insight:**  
Doanh thu thị trường có thể bị chi phối đáng kể bởi một nhóm nhỏ **hit titles**.

#### 🎮 Platform Opportunity

Một số nền tảng như **PS4 và X360** cho thấy phân phối doanh số tương đối rõ ở nhóm **1–3 triệu bản**, trong khi một số nền tảng có số lượng game lớn lại có nhiều sản phẩm nằm ở mức doanh số thấp.

**Key Insight:**  
Đối với các nhà phát triển **Indie hoặc AA**, lựa chọn platform phù hợp có thể giúp tiếp cận đúng nhóm khách hàng và giảm rủi ro thương mại.

> Platform performance cần được đánh giá cùng với **số lượng game, thời điểm phát hành và vòng đời platform** trước khi đưa ra quyết định đầu tư.


---
![image alt](https://github.com/NTThanh0405/PS4_videogame/blob/7b216f3515bb583d2a0dfa7c286fa567c5b16d1c/image/strip%20plot.png)

### Hình 5. Phân tích Phân phối Doanh số theo Genre – Strip Plot

#### 🔥 Action & Shooter

**Action và Shooter** là hai nhóm có quy mô doanh số lớn và xuất hiện nhiều tựa game đạt doanh số cao.

**Insight:**  
Đây là những phân khúc hấp dẫn về **Market Size**, nhưng đồng thời cũng có mức độ cạnh tranh cao.

#### 🎮 Misc / Platform / Sports

Các genre như **Misc, Platform và Sports** cho thấy sự phân tán doanh số đáng kể. Một số tựa game có thể đạt doanh số rất cao trong khi nhiều sản phẩm khác có doanh số thấp hơn.

**Insight:**  
Đây là những thị trường có khả năng tạo ra **breakout hits**, nhưng kết quả giữa các sản phẩm không đồng đều.

#### 🎯 Strategy & Adventure

**Strategy và Adventure** có ít tựa game đạt mức doanh số cực cao hơn so với Action hoặc Sports.

**Commercial Takeaway:**  
Với các genre có quy mô thị trường nhỏ hơn, chiến lược phù hợp có thể là **kiểm soát chi phí phát triển, tập trung vào niche audience và tối ưu ROI**.


---
![image alt](https://github.com/NTThanh0405/PS4_videogame/blob/7b216f3515bb583d2a0dfa7c286fa567c5b16d1c/image/joint%20plot.png)

### Hình 6. Phân tích Tương quan NA Sales & EU Sales

#### 📈 Correlation Pattern

Các điểm dữ liệu có xu hướng phân bố từ **góc dưới bên trái đến góc trên bên phải**, cho thấy **mối quan hệ đồng biến** giữa doanh số Bắc Mỹ và Châu Âu.

Nói cách khác, một tựa game có hiệu suất tốt tại Bắc Mỹ thường cũng có xu hướng đạt kết quả tốt tại Châu Âu.

#### 🌎 NA Market Dominance

Ở nhóm game có **NA Sales cao**, mức độ phân tán theo chiều ngang lớn hơn, cho thấy một số tựa game có thể đạt doanh số rất cao tại Bắc Mỹ nhưng không tăng tương ứng tại Châu Âu.

**Key Insight:**  
Bắc Mỹ có thể đóng vai trò là một thị trường quan trọng để đánh giá **Commercial Performance**, trong khi EU là thị trường bổ sung có mức độ tương quan đáng kể.

#### 💡 Commercial Takeaway

Doanh số tại Bắc Mỹ có thể được sử dụng như một **leading indicator** để đánh giá tiềm năng tại Châu Âu.

Tuy nhiên, đây không phải là quy luật cố định vì hiệu suất còn phụ thuộc vào:

- **Genre**
- **Platform**
- **Franchise**
- **Regional Market Characteristics**


---

## 📌 Overall Business Insights

Từ 6 biểu đồ trên, có thể rút ra một số kết luận chính:

1. **Action, Shooter và Sports** là những genre có quy mô thị trường lớn nhất.
2. **Total Sales và Average Sales** cung cấp hai góc nhìn khác nhau về tiềm năng của một genre.
3. Thị trường game có tính chất **Hit-Driven**, trong đó một số ít sản phẩm có thể đóng góp phần lớn doanh số.
4. **Platform** và **Region** có ảnh hưởng đáng kể đến hiệu suất bán hàng.
5. **NA Sales và EU Sales có tương quan thuận**, nhưng mức độ thành công giữa hai thị trường không hoàn toàn giống nhau.
6. Khi đánh giá cơ hội đầu tư, nên kết hợp **Market Size, Average Sales, Sales Volatility, Platform Performance và Regional Performance** thay vì chỉ nhìn vào một KPI duy nhất.

## 🗄️ SQL Business Analysis

### 1. 🎮 Cross-Platform Performance

| Game | PS4 Sales | Xbox One Sales | PS4 / Xbox One |
|---|---:|---:|---:|
| GTA V | 19.39M | 8.72M | 2.22x |
| Call of Duty: Black Ops 3 | 15.09M | 7.37M | 2.05x |
| Red Dead Redemption 2 | 13.94M | 5.77M | 2.42x |
| FIFA 18 | 11.80M | 3.14M | 3.76x |

**Key Insights:**

- **PS4 consistently outperforms Xbox One:** PS4 đạt doanh số cao hơn Xbox One ở tất cả các tựa game AAA được phân tích, với tỷ lệ từ **2.05x đến 3.76x**.
- **FIFA 18 có khoảng cách lớn nhất:** Doanh số PS4 cao gấp **3.76 lần** Xbox One.
- **Shooter có khoảng cách thấp hơn:** Các tựa game như Call of Duty cho thấy Xbox One vẫn có khả năng cạnh tranh tốt hơn trong nhóm FPS.

**Commercial Takeaway:**  
PS4 cho thấy lợi thế thương mại rõ rệt trong các tựa game AAA đa nền tảng, nhưng mức độ chênh lệch thay đổi theo từng genre và franchise.


---

### 2. 🏆 Top Games by Platform – DENSE_RANK()

Sử dụng **`DENSE_RANK()`** để xác định Top 5 tựa game có doanh số cao nhất trên từng platform.

#### PS4

| Rank | Game | Sales | Share |
|---:|---|---:|---:|
| 1 | GTA V | 19.39M | 3.26% |
| 2 | Call of Duty: Black Ops 3 | 15.09M | 2.53% |
| 3 | Red Dead Redemption 2 | 13.94M | 2.34% |
| 4 | Call of Duty: WWII | 13.40M | 2.25% |
| 5 | FIFA 18 | 11.80M | 1.98% |

#### Xbox One

| Rank | Game | Sales | Share |
|---:|---|---:|---:|
| 1 | GTA V | 8.72M | 3.24% |
| 2 | Call of Duty: Black Ops 3 | 7.37M | 2.74% |
| 3 | Call of Duty: WWII | 6.23M | 2.32% |
| 4 | Red Dead Redemption 2 | 5.77M | 2.14% |
| 5 | Minecraft | 5.43M | 2.02% |

**Key Insights:**

- **High similarity in Top Games:** 4/5 tựa game Top 5 trên hai nền tảng là giống nhau: **GTA V, Call of Duty: Black Ops 3, Red Dead Redemption 2 và Call of Duty: WWII**.
- **GTA V dẫn đầu cả hai platform**, đóng góp khoảng **3.24–3.26%** tổng doanh số của từng platform.
- **Platform-specific difference:** PS4 có FIFA 18 trong Top 5, trong khi Xbox One có Minecraft.


---

### 3. 🏢 Publisher Portfolio & Concentration Analysis

| Publisher | Games | Total Sales | Avg. Sales/Game | Top Game Contribution |
|---|---:|---:|---:|---:|
| Activision | 30 | 110.46M | 1.87M | 13.66% |
| Ubisoft | 49 | 90.73M | 1.01M | 4.82% |
| Electronic Arts | 23 | 85.33M | 1.98M | 12.82% |
| EA Sports | 19 | 70.24M | 1.85M | 16.80% |
| Sony Interactive Entertainment | 47 | 54.85M | 1.17M | 18.83% |

**Key Insights:**

- **Activision** đạt tổng doanh số cao nhất với **110.46M**.
- **Electronic Arts** có Average Sales/Game cao nhất trong nhóm, đạt **1.98M/game**.
- **Ubisoft** sở hữu portfolio lớn nhất (**49 titles**) nhưng Average Sales/Game thấp hơn (**1.01M**), đồng thời mức độ phụ thuộc vào top game thấp (**4.82%**).
- **Sony Interactive Entertainment** có mức độ tập trung doanh số cao nhất, với Top Game Contribution đạt **18.83%**.


---

### 4. 📈 Sales Trend by Release Year

| Year | PS4 Sales | YoY Growth | Xbox One Sales | YoY Growth |
|---:|---:|---:|---:|---:|
| 2014 | 115.85M | +302.8% | 62.12M | +210.1% |
| 2015 | 133.99M | +15.7% | 68.61M | +10.5% |
| 2016 | 135.72M | +1.3% | 57.37M | -16.4% |

**Key Insights:**

- **2014–2015:** Cả hai platform đều ghi nhận mức tăng trưởng mạnh sau khi ra mắt cuối năm 2013.
- **2016:** PS4 đạt đỉnh doanh số khoảng **135.72M**, trong khi Xbox One giảm **16.4% YoY** xuống **57.37M**.
- PS4 duy trì đà tăng trưởng tốt hơn Xbox One trong giai đoạn **2014–2016**.

**Commercial Takeaway:**  
Platform performance cần được đánh giá cùng với **lifecycle, release timing và YoY growth**, thay vì chỉ dựa vào tổng doanh số.


---

### 5. 🎯 Sales Tier Segmentation – ABC Analysis

Các tựa game được phân thành:

- **Blockbuster:** > 5M copies
- **Hit:** 1M–5M copies
- **Average & Niche:** < 1M copies

#### PS4

| Tier | Games | % Games | Sales | % Total Sales |
|---|---:|---:|---:|---:|
| Blockbuster | 23 | 2.2% | 204.96M | 34.4% |
| Hit | 121 | 11.7% | 273.06M | 45.8% |
| Average & Niche | 890 | 86.1% | 117.62M | 19.8% |

#### Xbox One

| Tier | Games | % Games | Sales | % Total Sales |
|---|---:|---:|---:|---:|
| Blockbuster | 8 | 1.3% | 48.90M | 18.2% |
| Hit | 66 | 10.8% | 141.18M | 52.5% |
| Average & Niche | 539 | 87.9% | 78.95M | 29.3% |

**Key Insights:**

- **PS4:** Chỉ **13.9% số lượng game** thuộc nhóm Blockbuster + Hit nhưng tạo ra **80.2% tổng doanh số**.
- **Xbox One:** **12.1% số lượng game** tạo ra **70.7% tổng doanh số**.
- PS4 có **23 Blockbuster titles**, cao hơn đáng kể so với **8 titles** của Xbox One.
- Trên Xbox One, nhóm **Hit (1M–5M)** đóng góp tới **52.5% tổng doanh số**.

**Commercial Takeaway:**  
Doanh số tập trung mạnh vào một tỷ lệ nhỏ các tựa game thành công, cho thấy đặc điểm **high revenue concentration** của thị trường game.


---

## 🎯 Overall SQL Insights

1. **PS4 có lợi thế thương mại rõ rệt** so với Xbox One trong các tựa game AAA đa nền tảng.
2. Các **AAA franchises** như GTA, Call of Duty và Red Dead Redemption có hiệu suất mạnh trên cả hai platform.
3. Hiệu suất publisher nên được đánh giá qua **Total Sales, Average Sales/Game và Revenue Concentration**.
4. **PS4 duy trì tăng trưởng tốt hơn** Xbox One trong giai đoạn 2014–2016.
5. Chỉ một tỷ lệ nhỏ tựa game tạo ra phần lớn doanh số, thể hiện đặc điểm **Hit-Driven Market**.

### 🧠 Key Business Takeaway

> **Game sales are highly concentrated around successful genres, platforms, franchises, and blockbuster titles. Therefore, a data-driven publishing strategy should evaluate not only market size, but also product efficiency, revenue concentration, regional performance, and platform lifecycle.**

# 🎮 Dự đoán Game Hit bằng Random Forest

## 1. Tổng quan dự án

Dự án này xây dựng một mô hình máy học để dự đoán xem một tựa game có đạt mức **Hit** (doanh số toàn cầu ≥ 1 triệu bản) hay không.

Mô hình được huấn luyện trên dữ liệu doanh số game năm 2016 và sử dụng thuật toán **Random Forest Classifier**.

## 2. Vấn đề cần giải quyết

- Làm thế nào để ước lượng khả năng thành công của một game trước khi ra mắt?
- Những yếu tố nào ảnh hưởng nhiều nhất đến doanh số của game?

## 3. Dữ liệu

- Nguồn dữ liệu: Video Game Sales 2016
- Số lượng quan sát: **16.719 game**
- Các thông tin chính: tên game, nền tảng, thể loại, nhà phát hành, doanh số theo khu vực, điểm đánh giá từ critic và người chơi…

## 4. Các bước thực hiện

### 4.1. Feature Engineering
- Tạo biến `Is_Franchise`: kiểm tra game có thuộc series lớn hay không (Mario, Call of Duty, GTA, FIFA…).
- Tạo biến `Pre_Launch_Hype_Score`: điểm số thể hiện mức độ quan tâm trước khi game ra mắt (giả lập).
- Gom nhóm nhà phát hành: giữ lại Top 20 publisher, các publisher còn lại gộp thành nhóm “Other”.

### 4.2. Xây dựng mô hình
- Sử dụng **Random Forest Classifier**.
- Áp dụng `class_weight='balanced'` để xử lý tình trạng mất cân bằng giữa lớp Hit và Non-Hit.
- Xây dựng Pipeline kết hợp tiền xử lý dữ liệu và mô hình.

### 4.3. Đánh giá mô hình
- Các chỉ số: Accuracy, Precision, Recall.
- Confusion Matrix.
- Feature Importance để xem đặc trưng nào quan trọng nhất.

## 5. Kết quả chính

- Mô hình hoạt động ổn định sau khi điều chỉnh ngưỡng phân loại.
- Các đặc trưng có ảnh hưởng lớn nhất đến khả năng đạt Hit gồm:
  - `Pre_Launch_Hype_Score`
  - `Is_Franchise`
  - Nhà phát hành (Publisher)

![Confusion Matrix](images/confusion_matrix.png)

![Feature Importance](images/feature_importance.png)

## 6. Cách chạy dự án

```bash
# Cài đặt thư viện cần thiết
pip install -r requirements.txt

# Mở notebook
jupyter notebook notebooks/Predict_videogame.ipynb
