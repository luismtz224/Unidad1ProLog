FROM swipl:stable
WORKDIR /app
COPY . .
EXPOSE 8000
# thread_get_message(_) deja a Prolog esperando para que el servidor no se apague
CMD ["swipl", "-g", "thread_get_message(_)", "web.pl"]
