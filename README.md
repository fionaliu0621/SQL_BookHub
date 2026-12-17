# SQL_BookHub

校園二手書交易平台 BookHub。

線上網站：https://sql-bookhub.onrender.com

## 使用工具

| 類別 | 工具 |
|---|---|
| 後端 | Python、Flask |
| 前端 | HTML、CSS |
| 資料庫 | [Neon](https://neon.com)（雲端 PostgreSQL） |
| 網站部署 | [Render](https://render.com) |

## 安裝

安裝需要的套件：

```bash
pip install flask "psycopg[binary]" python-dotenv pillow gunicorn
```

也可以直接使用專案裡的 `requirements.txt`：

```bash
pip install -r requirements.txt
```

### 套件說明

| 套件 | 用途 |
|---|---|
| `flask` | 建立前後端頁面與 API |
| `psycopg[binary]` | 連接 Neon PostgreSQL |
| `python-dotenv` | 從 `.env` 讀取 `DATABASE_URL` 與 `SECRET_KEY` |
| `pillow` | 處理賣家上傳的圖片 |
| `gunicorn` | 在 Render 等主機上執行 Flask |
| `werkzeug` | 密碼雜湊（Flask 會一併安裝） |

### 環境變數

在專案根目錄建立 `.env`（不要上傳到 Git）：

```
DATABASE_URL=你的 Neon 連線字串
SECRET_KEY=一串隨機的長字串
```

## 執行

```bash
py run.py
```

啟動後會顯示：

```
 * Running on http://127.0.0.1:5000
```

按住 `Ctrl` 並點擊網址即可開啟網站。

## 停止

在終端機按 `Ctrl + C`。

## 測試帳號

**買家**

| Email | 密碼 |
|---|---|
| waruntorn04@gmail.com | mudeng888 |

**賣家**

| Email | 密碼 |
|---|---|
| kimberly@gmail.com | Ilovemyceo |
| jab@gmail.com | JJJJ1234 |
