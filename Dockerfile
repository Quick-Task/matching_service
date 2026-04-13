FROM ruby:3.2

WORKDIR /app

# instalar dependencias
RUN apt-get update -qq && apt-get install -y nodejs postgresql-client netcat-openbsd
# copiar proyecto
COPY . .

# instalar gems
RUN bundle install

# exponer puerto
EXPOSE 3000

# correr rails
CMD ["bash", "start.sh"]