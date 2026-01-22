## Многоступенчатая сборка для уменьшения размера образа
## Этап сборки
#FROM gradle:8.10-jdk21-alpine AS builder
#
## Установка рабочей директории
#WORKDIR /app
#
## Копирование Gradle файлов для кэширования зависимостей
#COPY build.gradle settings.gradle* gradle.properties gradlew ./
#COPY gradle ./gradle
#
## Установка прав на выполнение для gradlew
#RUN chmod +x gradlew
#
## Скачивание зависимостей (кэшируется отдельно)
#RUN ./gradlew dependencies --no-daemon || true
#
## Копирование исходного кода
#COPY src ./src
#
## Сборка приложения без тестов
#RUN ./gradlew clean build -x test -x spotlessJavaCheck --no-daemon
#
## Финальный этап для минимального образа
#FROM eclipse-temurin:21-jre-alpine
#
## Установка рабочей директории
#WORKDIR /app
#
## Создание пользователя для безопасного запуска
#RUN addgroup -S spring && adduser -S spring -G spring
#USER spring:spring
#
## Копирование JAR файла из этапа сборки
#COPY --from=builder /app/build/libs/*.jar app.jar
#
## Копирование Liquibase миграций
#COPY --from=builder /app/src/main/resources/db/changelog /app/db/changelog
#
## Открытие порта
#EXPOSE 8082
#
## Запуск приложения с поддержкой Kubernetes проб
#ENTRYPOINT ["java", "-jar", "/app/app.jar", "--spring.profiles.active=docker", "--management.endpoint.health.probes.enabled=true"]

# Многоступенчатая сборка
FROM gradle:8.10-jdk21-alpine AS builder
WORKDIR /app
COPY . .
RUN ./gradlew clean build -x test -x spotlessJavaCheck --no-daemon

# Финальный образ
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
RUN addgroup -S spring && adduser -S spring -G spring
USER spring:spring
COPY --from=builder /app/build/libs/*.jar app.jar
EXPOSE 8082
ENTRYPOINT ["java", "-jar", "/app/app.jar"]