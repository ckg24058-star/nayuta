# Python 3.11の軽量版を使用
FROM python:3.11-slim

# コンテナ内の作業ディレクトリを設定
WORKDIR /code

# 依存ライブラリをインストール
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# アプリケーションコードをコピー
COPY . .

# FastAPIを起動（ホットリロード有効）
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]