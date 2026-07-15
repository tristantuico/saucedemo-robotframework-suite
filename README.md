# SauceDemo UI Regression Suite

A keyword-driven Robot Framework suite covering the full [SauceDemo](https://www.saucedemo.com/) shopper journey — login, product sorting, cart operations, and checkout — built to run in CI on every merge.

## Why SauceDemo

SauceDemo (Swag Labs) is Sauce Labs' public demo e-commerce app, purpose-built as a stable target for practicing UI test automation. It ships with six distinct user types (standard, locked-out, problem, performance-glitch, error, visual), each simulating a different real-world failure mode — which makes it a good stand-in for the kind of edge cases that show up in production apps.

## What's covered

- **Login** (`tests/login.robot`) — all six SauceDemo user types, plus invalid-credential handling
- **Cart & sorting** (`tests/cart.robot`) — name/price sort order, add/remove items, cart badge accuracy
- **Checkout** (`tests/checkout.robot`) — form validation (missing fields), order summary math, confirmation state

All test files share a keyword library (`resources/keywords.robot`) so login, cart actions, and checkout steps stay consistent and test cases read like plain English.

## Structure

```
saucedemo-suite/
├── resources/
│   └── keywords.robot      # shared keywords, locators, test data
├── tests/
│   ├── login.robot
│   ├── cart.robot
│   └── checkout.robot
├── requirements.txt
└── README.md
```

## Running locally

```bash
pip install -r requirements.txt
robot --outputdir results tests/
```

Requires Chrome/Chromedriver on PATH (or adjust `${BROWSER}` in `resources/keywords.robot` to your driver of choice). Tests run headless by default.

## Notes

- Locators are scoped to SauceDemo's current DOM structure (`id`/`css` selectors on `user-name`, `password`, `add-to-cart-*`, etc.) as of this suite's last update.
- `performance_glitch_user` intentionally has a longer wait timeout in `login.robot` to account for its simulated slow load.
