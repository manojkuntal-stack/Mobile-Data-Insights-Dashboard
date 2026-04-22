# Use official Python base (slim) and install JupyterLab
FROM python:3.11-slim

# Set workdir
WORKDIR /app

# Copy notebook into container
COPY my-notebook.ipynb /app/my-notebook.ipynb

# Optional: copy requirements if you have one
# COPY requirements.txt /app/requirements.txt

# Copy everything (code + dataset) into container
COPY . /app


# Install dependencies: jupyterlab + common libs (edit to match your notebook)
RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
    && rm -rf /var/lib/apt/lists/*

# If you have requirements, install them. Otherwise install jupyterlab and numpy/pandas as example
# RUN pip install -r requirements.txt
RUN pip install --no-cache-dir jupyterlab numpy pandas matplotlib

# Expose Jupyter port
EXPOSE 8888

# Start JupyterLab on container start, allow remote access without browser and no token (for local dev only)
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--NotebookApp.token=''"]
