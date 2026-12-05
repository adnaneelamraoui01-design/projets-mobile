# 📱 TP1 — Calculatrice Multi-Modes & Convertisseur (Android)

Application mobile Android développée en **Java** sous **Android Studio**, combinant un écran de connexion utilisateur, une calculatrice standard, une calculatrice scientifique ainsi que des convertisseurs de devises et de températures dans un thème sombre moderne.

---

## ✨ Fonctionnalités principales

* **Authentification utilisateur :** Saisie du nom d'utilisateur au démarrage et affichage d'un message d'accueil personnalisé (*Toast* « Bienvenue »).
* **Navigation latérale (Navigation Drawer) :** Menu coulissant permettant de basculer facilement entre les différents modes de l'application (*Standard*, *Scientifique*, *Devise*, *Température*).
* **Calculatrice Standard :** Opérations arithmétiques de base (`+`, `-`, `×`, `÷`, `%`), gestion des parenthèses/effacement (`CE`, `C`, retour arrière) et fonctions rapides (`1/x`, `x²`, `√x`).
* **Calculatrice Scientifique :** Calculs avancés incluant la trigonométrie (`sin`, `cos`, `tan`, mode `DEG`), les logarithmes (`ln`, `log`), les constantes (`π`, `e`), les puissances (`x²`, `xʸ`), les racines (`√`), l'inverse (`1/x`) et la factorielle (`n!`).
* **Convertisseur de Devises :** Conversion en temps réel entre différentes devises (ex. `EUR` vers `MAD`) avec bouton d'inversion rapide et mise à jour des taux via l'API **exchangerate-api.com**.
* **Convertisseur de Températures :** Conversion instantanée entre Celsius (`°C`), Fahrenheit (`°F`) et autres unités avec bouton d'inversion rapide.

---

## 📸 Captures d'écran

| Écran de connexion | Calculatrice Standard | Menu latéral |
| :---: | :---: | :---: |
| <img src="screens/login.jpeg" width="240" alt="Écran de connexion"/> | <img src="screens/standard.jpeg" width="240" alt="Calculatrice Standard"/> | <img src="screens/menu.jpeg" width="240" alt="Menu de navigation"/> |

| Calculatrice Scientifique | Convertisseur de Devises | Convertisseur de Températures |
| :---: | :---: | :---: |
| <img src="screens/scientifique.jpeg" width="240" alt="Calculatrice Scientifique"/> | <img src="screens/argent.jpeg" width="240" alt="Convertisseur de Devises"/> | <img src="screens/temperature.jpeg" width="240" alt="Convertisseur de Températures"/> |

---

## 🛠️ Technologies utilisées

* **Langage :** Java
* **IDE :** Android Studio
* **Interface utilisateur :** XML (`DrawerLayout`, `NavigationView`, `Spinner`, `EditText`, boutons circulaires stylisés)
* **API externe :** [ExchangeRate-API](https://www.exchangerate-api.com/) pour les taux de change
```[cite: 3, 4, 5, 6, 7, 8]
