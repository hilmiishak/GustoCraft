# 🔥 Gustocraft - AI-Powered Social Recipe Platform

**Gustocraft** is a modern, full-stack Java web application that combines social recipe sharing with Artificial Intelligence. Users can discover recipes based on ingredients they currently have, manage their own digital cookbooks, and interact with an AI Chef for personalized culinary advice.

## 🚀 Key Features

### 🤖 AI Integration (Google Gemini)
* **Smart Pantry Search:** Chat with the AI Chef to find recipes based on specific ingredients you have at home.
* **Culinary Advice:** Get instant tips, substitutions, and cooking instructions via the integrated chatbot.

### 👨‍🍳 User Dashboard & Cookbook
* **My Cookbook:** Users can Create, Read, Update, and Delete (CRUD) their own recipes.
* **Personalized Dashboard:** View real-time statistics (Recipe Views, Favorites, Reviews) and personalized recommendations.

### 🌍 Social Community
* **Reviews & Ratings:** Users can rate and review recipes shared by others.
* **Favorites:** Save interesting recipes to a personal "Favorites" list for quick access.
* **Trending:** Homepage displays "Featured" and "Trending" recipes based on popularity.

---

## 🛠️ Tech Stack

* **Backend:** Java EE (Servlets, JSP, JSTL)
* **Frontend:** HTML5, CSS3, Bootstrap 5, JavaScript (AJAX/Fetch API)
* **Database:** MySQL (Relational Data, Foreign Keys)
* **AI API:** Google Gemini 1.5 Flash
* **Build Tool:** Maven
* **Server:** Apache Tomcat 9.0

---

## ⚙️ Installation & Setup

Follow these steps to run the project locally:

### 1. Prerequisites
* Java Development Kit (JDK 8 or higher)
* Apache Maven
* Apache Tomcat 9
* MySQL Server & Workbench

### 2. Database Setup
1.  Open **MySQL Workbench**.
2.  Create a new schema named `gustocraft`.
3.  Import the provided SQL script (`database_setup.sql`) to create tables (users, recipes, reviews, favorites) and seed initial data.
    ```sql
    CREATE DATABASE gustocraft;
    USE gustocraft;
    -- (Run the tables creation script here)
    ```

### 3. Clone & Configure
1.  Clone this repository or download the source code.
2.  Open `src/main/resources/db.properties` (or `DatabaseUtil.java`) and update your MySQL credentials:
    ```java
    private static final String URL = "jdbc:mysql://localhost:3306/gustocraft";
    private static final String USER = "root";
    private static final String PASSWORD = "your_password";
    ```

### 4. AI Configuration
1.  Get a free API Key from [Google AI Studio](https://aistudio.google.com/).
2.  Open `src/main/java/com/gustocraft/servlet/ChatbotServlet.java`.
3.  Paste your key:
    ```java
    private static final String API_KEY = "YOUR_GEMINI_API_KEY_HERE";
    ```

### 5. Build & Run
1.  Open the project in your IDE (IntelliJ/Eclipse) or terminal.
2.  Build the project using Maven:
    ```bash
    mvn clean package
    ```
3.  Deploy the generated `.war` file to your Tomcat `webapps` folder.
4.  Start Tomcat and visit:
    `http://localhost:8080/gustocraft`

---

## 📸 Screenshots

### 🏠 Home Page
*(Add a screenshot of your new landing page here)*

### 📊 Dashboard
*(Add a screenshot of the user dashboard with stats)*

### 🤖 AI Chef Chat
*(Add a screenshot of the chatbot conversation)*

---

## 🔮 Future Improvements
* **Image Uploads:** Allow users to upload actual photos instead of using image URLs.
* **Social Login:** Integrate Google/Facebook Login (OAuth).
* **Meal Planner:** Add a calendar feature to plan meals for the week.

---

## 📝 License
This project was developed for educational purposes.