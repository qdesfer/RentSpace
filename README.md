# RentSpace 🏠

**RentSpace**  це pet-проєкт для керування орендою приміщень. Реалізовано на Java з використанням Spring Boot та Maven. У фокусі — робота з базою даних MySQL та побудова інтерфейсу за допомогою Thymeleaf.

---

## 🔧 Технології

- Java 17+
- Spring Boot
- Spring Data JPA
- Spring Security
- Maven
- MySQL
- Thymeleaf (або REST для фронтенду)
- IntelliJ IDEA

---

## 🚀 Запуск проєкту

### 1. Клонування репозиторію

```bash
git clone https://github.com/your-username/RentSpace.git
cd RentSpace
```

### 2. Створення бази даних

Увійдіть до MySQL та створіть порожню базу:

```sql
CREATE DATABASE rent_space;
```
### 3. Імпорт бази даних
Імпортуйте дамп до бази:

```bash
mysql -u root -p rent_space < rent_space_dump.sql
```
### 4. Запустіть проект через IntelliJ IDEA

