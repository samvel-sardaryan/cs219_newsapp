# News App (Flutter – Part 1 & Part 2)

This app displays top news headlines using NewsAPI.

---

## Get an API Key

1. Go to https://newsapi.org
2. Click “Get API Key” and sign up
3. Copy your API key

---

## How to Run the App

In the root of the project, run:

flutter pub get

Then run the app with your API key:

flutter run --dart-define=NEWS_API_KEY=YOUR_API_KEY_HERE

Do not put your API key directly in the code  
Do not push your API key to GitHub

---

## Branch Structure

- part1 – Basic news list using API
- part2 – Extended features built on top of Part 1

Switch branches using:

git checkout part1  
or  
git checkout part2

---

## Result

When the app runs correctly, top news headlines will be shown on the home screen.
