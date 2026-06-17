# Ruby Method of the Day

A demonstration project showcasing a package-based architecture for Ruby on Rails, combined with a React frontend. This is **not a fully functional application** — it serves as a structural reference for how a Rails backend can be organized using a clean package structure under `/lib`, and how it can communicate with a React frontend via GraphQL.

## What This Project Demonstrates

- **Package structure in Ruby/Rails** — how to divide backend logic into self-contained packages under `/lib`
- **GraphQL API** with [Apollo](https://www.apollographql.com/) as the communication layer between frontend and backend
- **React frontend** consuming a Rails backend via Apollo Client and GraphQL

## Concept

The app represents a *Ruby Method of the Day* platform:

- Every day, a **random Ruby method** is selected and featured
- Users can browse a **complete list of Ruby methods and classes**

## Project Structure

```
.
├── app/                    # Standard Rails app directory
│   └── graphql/            # GraphQL Logic
│   └── javascript/         # React application
│       ├── components/     # UI components
│       └── interfaces/     # Interfaces for data
│       └── routes-manager/ # Routes Manager
├── db/                     # db Migrations
├── lib/
│   └── packages/           # Backend logic divided into packages
│       ├── methods/        # Package: Ruby method data & selection logic
│       ├── classes/        # Package: Ruby class definitions
└──     └── ...             # Further domain packages
```

## Tech Stack

| Layer | Technology |
|---|---|
| Backend | Ruby on Rails |
| API | GraphQL |
| Frontend | React |
| GraphQL Client | Apollo Client |
| Package structure | Custom `/lib` packages |

## Purpose

This project is intended as a **structural example only**. The focus is on demonstrating:

1. How Rails backend logic can be cleanly separated into domain packages
2. How a React frontend communicates with Rails via a GraphQL interface using Apollo
3. How such an architecture might look in a real "Method of the Day" application

> ⚠️ This is not a production-ready application. Some features may be incomplete or purely illustrative.

## Related Concepts

- [Clean Architecture in Ruby](https://github.com/topics/clean-architecture)
