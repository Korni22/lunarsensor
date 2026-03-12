FROM python:3-alpine

WORKDIR /app

COPY homeassistant_addon/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY homeassistant_addon/lunarsensor.py .

ENV HOME_ASSISTANT_URL=http://homeassistant:8123
ENV SENSOR_ENTITY_ID=""

EXPOSE 8000

CMD ["uvicorn", "--host", "0.0.0.0", "lunarsensor:app"]
