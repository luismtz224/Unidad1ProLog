FROM swipl:stable
WORKDIR /app
COPY . .
EXPOSE 8000
CMD ["swipl", "-g", "thread_get_message(_)", "web.pl"]