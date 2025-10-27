# CPS498-Interventive-Learning

## Project Overview
This project is part of the Senior Design course at **Central Michigan University**. The goal is to develop an **inventive learning platform** that enhances student education using **AI-driven interventions** and adaptive learning strategies.

---

## **Technologies Used**
### **Frontend**
- **React** (with Vite)
- **React Router**
- **TypeScript**
- **SCSS** (for styling)

### **Backend**
- **Java + Spring Boot** (Gradle)
- **PostgreSQL** (Database)
- **Redis** (for caching)
- **Docker** (for containerization)

### **Development Tools**
- **Version Control**: Git, GitHub
- **Project Management**: JIRA
- **Build Tools**: Gradle, Vite
- **Linting**: ESLint
- **Package Managers**: npm, Gradle

---

## **Installation**
### **1. Clone the repository (for authorized users only)**
```bash
 git clone https://github.com/pkinnicutt/ivl25.git
 cd CPS498-Interventive-Learning
```
### **2. Setup Backend(Spring Boot)**
#### 1. Ensure you have Java 21+ and Gradle installed.
#### 2. Setup application-local.properties inside src/main/resourcers acquired from an administrator
#### 3. Inside the utility and assessment manager back-end folders, run: 
```bash
    ./gradlew bootRun --args='--spring.profiles.active=local' # for Linux/MacOS/MSPS
    gradlew bootRun --args='--spring.profiles.active=local' # for Windows
```
#### 4. The backend will start at http://localhost:xxxx #replace x's with your port 
#### 5. Inside the ai back-end folder, create an ```apikey.txt``` file and place your OpenAI api key there
#### 6. In the same folder, create an ```application-dev.properties``` and copy the database properties from one of the other backend services
#### 7. Inside the ai back-end folder, run:
```bash
python main.py
```
### **4. Setup Front-end (React)**
#### 1. Install dependencies: 
```bash
    npm install 
```
#### 2. Set environment variables
```bash
# for Linux/MacOS/MSPS
export VITE_UTILITY_URL=http://localhost:8080/
export VITE_ASSESSMENT_URL=http://localhost:8081/
export AI_SERVICE_URL=http://localhost:5001/
# for Windows
set VITE_UTILITY_URL=http://localhost:8080/
set VITE_ASSESSMENT_URL=http://localhost:8081/
set AI_SERVICE_URL=http://localhost:5001/
```
#### 3. Start the development server: 
```bash
    npm run dev
```
#### 3. The front-end will be available at http://localhost:5173 
## **Connecting Development environment (front-end) to the back-end**

