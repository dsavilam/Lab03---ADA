FROM spark:4.0.1-java21-python3

# Install pip + Jupyter
USER root

RUN apt-get update && \
    apt-get install -y python3-pip && \
    pip3 install --no-cache-dir jupyterlab pandas matplotlib seaborn scikit-learn pyspark

RUN useradd -ms /bin/bash sparkuser

RUN mkdir -p /opt/workspace && \
    chown -R sparkuser:sparkuser /opt/workspace

USER sparkuser

# Create working directory
WORKDIR /opt/workspace
# Expone puerto Jupyter 8888 y Spark UI 4040
EXPOSE 8888
EXPOSE 4040

ENV JUPYTER_TOKEN=analitica_datos_javeriana
# Start Jupyter
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
