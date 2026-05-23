const express = require('express');
const cors = require('cors'); // 1. Import the cors package
const app = express();
const port = 3000;

app.use(cors()); // 2. Enable CORS for all incoming requests

app.get('/', (req, res) => {
  res.send('Hello World!');
});

app.get('/login', (req, res) => {
  res.send('hello soyeb!');
});

app.get('/api/jokes', (req, res) => {
  const jokesList = [
    {
        id: 1,
        content: "Why don't scientists trust atoms? Because they make up everything!",
        jokes: "Science Joke",
        _is_for_adult: false
    },
    {
        id: 2,
        content: "What do you call a fake noodle? An impasta!",
        jokes: "Food Joke",
        _is_for_adult: false
    },
    {
        id: 3,
        content: "Why did the scarecrow win an award? Because he was outstanding in his field!",
        jokes: "Puns",
        _is_for_adult: false
    },
    {
        id: 4,
        content: "How does a penguin build its house? Igloos it together!",
        jokes: "Animal Joke",
        _is_for_adult: false
    },
    {
        id: 5,
        content: "What do you call a belt made out of watches? A waist of time!",
        jokes: "Puns",
        _is_for_adult: false
    },
    {
        id: 6,
        content: "Why did the bicycle fall over? Because it was two tired!",
        jokes: "Classic Joke",
        _is_for_adult: false
    },
    {
        id: 7,
        content: "What room do ghosts avoid? The living room!",
        jokes: "Spooky Joke",
        _is_for_adult: false
    },
    {
        id: 8,
        content: "Why do programmers wear glasses? Because they can't C#!",
        jokes: "Tech Joke",
        _is_for_adult: false
    },
    {
        id: 9,
        content: "What do you call a sleeping dinosaur? A dino-snore!",
        jokes: "Kid Joke",
        _is_for_adult: false
    },
    {
        id: 10,
        content: "Why did the math book look sad? Because it had too many problems!",
        jokes: "School Joke",
        _is_for_adult: false
    }
  ];

  res.json(jokesList);
});

app.listen(port, () => {
  console.log(`Example app listening on port ${port}`);
});