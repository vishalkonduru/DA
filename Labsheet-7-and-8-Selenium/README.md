# Labsheet 7 & 8: Selenium Automation

This folder contains the practical notes for both Selenium WebDriver experiments.

## Requirements
- JDK 17
- Maven
- Google Chrome
- Selenium WebDriver (managed by Maven)

## Labsheet 7: Login Page Automation

**Aim:** Automate a local login page and verify valid credentials, invalid credentials, and required-field validation.

| Test | Username | Password | Expected result |
|---|---|---|---|
| 1 | admin | admin123 | Login successful |
| 2 | admin | wrongpass | Invalid username or password |
| 3 | wronguser | admin123 | Invalid username or password |
| 4 | Empty | Empty | Browser required-field validation prevents submission |

**Run:** From the experiment's Maven project directory:

```powershell
mvn clean compile exec:java
```

For headless execution:

```powershell
mvn -Dselenium.headless=true clean compile exec:java
```

## Labsheet 8: Mini Shopping Cart Automation

**Aim:** Automate a shopping cart and verify item count and total price.

Products:
- Wireless Mouse: ₹499
- Mechanical Keyboard: ₹999

| Test | Action | Expected cart count | Expected total |
|---|---|---:|---:|
| 1 | Add mouse once | 1 | ₹499 |
| 2 | Add keyboard once | 1 | ₹999 |
| 3 | Add both products | 2 | ₹1,498 |
| 4 | Add mouse twice | 2 | ₹998 |

**Run:** From the experiment's Maven project directory:

```powershell
mvn -Dselenium.headless=true clean compile exec:java
```

## Notes
- Run Maven commands from the directory containing that experiment's `pom.xml`.
- Selenium Manager can resolve the browser driver automatically when the environment permits it.
- The login and shopping-cart pages are local HTML test pages.
- Keep Java source files, HTML resources, and the Maven `pom.xml` together in each experiment project.
- Generated folders such as `target/` should not be committed.

## Result
The two experiments demonstrate browser automation with Selenium WebDriver, including form validation, positive and negative login scenarios, cart operations, item counts, and price calculations.
