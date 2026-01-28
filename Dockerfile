FROM python:3.11-slim

# 1) Install OS dependencies required for manim + pip building wheels
RUN apt-get update && apt-get install -y \
    ffmpeg \
    git \
    build-essential \
    pkg-config \
    python3-dev \
    libcairo2 \
    libcairo2-dev \
    libpango1.0-dev \
    libpangocairo-1.0-0 \
    pango1.0-tools \
    libffi-dev \
    && rm -rf /var/lib/apt/lists/*

# 2) Workdir
WORKDIR /app

# 3) Copy only requirements first (better caching)
COPY requirements.txt /app/requirements.txt

# 4) Upgrade pip tools
RUN pip install --no-cache-dir --upgrade pip setuptools wheel

# 5) Install python deps
RUN pip install --no-cache-dir -r requirements.txt

# 6) Copy rest of your project
COPY . /app

# 7) Env vars
ENV MANIM_EXECUTABLE=manim
ENV PORT=8000

EXPOSE 8000

# 8) Run MCP server
CMD ["python", "main.py"]
