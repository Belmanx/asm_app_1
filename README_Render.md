# Instrucciones para desplegar en Render

1. Crea un repositorio en GitHub con estos archivos.
2. Ve a https://render.com, inicia sesión y selecciona "New Web Service".
3. Conecta tu repositorio y elige:
   - Runtime: Python
   - Build Command: `pip install -r requirements.txt`
   - Start Command: `python app.py`
4. Render detectará automáticamente el `Procfile` y ejecutará tu aplicación.
