# Contributing Guidelines

Thank you for your interest in contributing to the **2024 Lok Sabha Election Analysis Dashboard** project! We welcome contributions that help improve data processing, SQL analysis, visualizations, and documentation.

To ensure a smooth collaboration, please read and follow these guidelines.

---

## 🚀 How to Contribute

### 1. Fork the Repository
Click the **Fork** button at the top-right corner of this repository page to create a copy of the project on your GitHub account.

### 2. Clone Your Fork
Clone the forked repository to your local machine:
```bash
git clone https://github.com/YOUR_USERNAME/2024-Lok-Sabha-Election-Analysis.git
cd 2024-Lok-Sabha-Election-Analysis
```

### 3. Create a New Branch
Create a descriptive branch for the feature or fix you are working on:
```bash
git checkout -b feature/your-feature-name
# Or for a bug fix:
git checkout -b bugfix/your-fix-name
```

### 4. Implement Changes & Test
* Write clean, commented, and self-documenting code.
* If you are editing notebooks or SQL queries, ensure they run successfully without errors.
* Keep datasets or figures inside their respective directories (`Dataset/` or `Images/`).

### 5. Commit Your Changes
Use clear and descriptive commit messages following standard conventions:
```bash
git commit -m "feat: add SQL query for state-wise turnout analysis"
```

### 6. Push to Your Fork
Push your local branch to your GitHub repository:
```bash
git push origin feature/your-feature-name
```

### 7. Open a Pull Request (PR)
* Navigate to the original repository on GitHub.
* You will see a prompt to compare and open a Pull Request.
* Click **Create Pull Request**, provide a detailed description of your changes, reference any related issues, and submit it for review.

---

## 📋 Repository Guidelines

* **Code Quality**: Keep Python scripts and Jupyter Notebooks clean. Ensure variable names are intuitive and follow PEP 8 styling.
* **SQL Conventions**: Write SQL keywords in uppercase (e.g., `SELECT`, `WHERE`, `GROUP BY`) and use meaningful aliases for joined tables.
* **Data Privacy**: Do not commit any sensitive user credentials, database passwords, or private environment files. Keep them in a `.env` file (which is ignored by Git).
* **Documentation**: If you add new parameters or modify the folder structure, update the corresponding `README.md` and document your changes.
* **Issues**: Feel free to open an issue if you find a bug, have a feature request, or need clarification on the dataset schema.
